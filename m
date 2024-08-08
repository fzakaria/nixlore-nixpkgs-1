From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] mongodb-7_0: init at 7.0.12
Date: Thu, 08 Aug 2024 16:24:29 +0000
Message-ID: <333258.patch.b0b29b7f8547@nixpkgs.nixlore.dev>
In-Reply-To: <333258@nixpkgs.nixlore.dev>
References: <333258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333258/commits/b0b29b7f85470863a54ff97b7ddb7b436a3b2767
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/mongodb/7.0.nix            | 29 ++++++++++++++
 ...struct-disable-mongo-tooling-metrics.patch | 39 +++++++++++++++++++
 pkgs/servers/nosql/mongodb/mongodb.nix        | 23 ++++++++---
 pkgs/top-level/all-packages.nix               | 13 +++++++
 4 files changed, 98 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/servers/nosql/mongodb/7.0.nix
 create mode 100644 pkgs/servers/nosql/mongodb/SConstruct-disable-mongo-tooling-metrics.patch

diff --git a/pkgs/servers/nosql/mongodb/7.0.nix b/pkgs/servers/nosql/mongodb/7.0.nix
new file mode 100644
index 000000000000..c06fe9b2ff50
--- /dev/null
+++ b/pkgs/servers/nosql/mongodb/7.0.nix
@@ -0,0 +1,29 @@
+{
+  stdenv,
+  callPackage,
+  sasl,
+  boost,
+  Security,
+  CoreFoundation,
+  cctools,
+  avxSupport ? stdenv.hostPlatform.avxSupport,
+}:
+
+let
+  buildMongoDB = callPackage ./mongodb.nix {
+    inherit
+      sasl
+      boost
+      Security
+      CoreFoundation
+      cctools
+      stdenv
+      ;
+  };
+in
+buildMongoDB {
+  inherit avxSupport;
+  version = "7.0.12";
+  sha256 = "sha256-kB1Q0dcxB7G/usGs44GTST4766Mb3cCsZRG9Dd+RfRk=";
+  patches = [ ./SConstruct-disable-mongo-tooling-metrics.patch ];
+}
diff --git a/pkgs/servers/nosql/mongodb/SConstruct-disable-mongo-tooling-metrics.patch b/pkgs/servers/nosql/mongodb/SConstruct-disable-mongo-tooling-metrics.patch
new file mode 100644
index 000000000000..529d7a783a1d
--- /dev/null
+++ b/pkgs/servers/nosql/mongodb/SConstruct-disable-mongo-tooling-metrics.patch
@@ -0,0 +1,39 @@
+--- a/SConstruct	2024-06-19 03:26:19 UTC
++++ a/SConstruct
+@@ -23,7 +23,6 @@ import SCons.Script
+
+ import SCons
+ import SCons.Script
+-from mongo_tooling_metrics.lib.top_level_metrics import SConsToolingMetrics
+ from site_scons.mongo import build_profiles
+
+ # This must be first, even before EnsureSConsVersion, if
+@@ -1653,16 +1652,6 @@ env.AddMethod(lambda env, name, **kwargs: add_option(n
+ del envDict
+ env.AddMethod(lambda env, name, **kwargs: add_option(name, **kwargs), 'AddOption')
+
+-# The placement of this is intentional. Here we setup an atexit method to store tooling metrics.
+-# We should only register this function after env, env_vars and the parser have been properly initialized.
+-SConsToolingMetrics.register_metrics(
+-    utc_starttime=datetime.utcnow(),
+-    artifact_dir=env.Dir('$BUILD_DIR').get_abspath(),
+-    env_vars=env_vars,
+-    env=env,
+-    parser=_parser,
+-)
+-
+ if get_option('build-metrics'):
+     env['BUILD_METRICS_ARTIFACTS_DIR'] = '$BUILD_ROOT/$VARIANT_DIR'
+     env.Tool('build_metrics')
+@@ -1799,9 +1788,9 @@ if has_option('variables-help'):
+     print(env_vars.GenerateHelpText(env))
+     Exit(0)
+
+-unknown_vars = env_vars.UnknownVariables()
+-if unknown_vars:
+-    env.FatalError("Unknown variables specified: {0}", ", ".join(list(unknown_vars.keys())))
++#unknown_vars = env_vars.UnknownVariables()
++#if unknown_vars:
++#    env.FatalError("Unknown variables specified: {0}", ", ".join(list(unknown_vars.keys())))
+
+ install_actions.setup(env, get_option('install-action'))
diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
index d1cc3030afd2..684852c81f57 100644
--- a/pkgs/servers/nosql/mongodb/mongodb.nix
+++ b/pkgs/servers/nosql/mongodb/mongodb.nix
@@ -47,7 +47,6 @@ let
 
   system-libraries = [
     "boost"
-    "pcre"
     "snappy"
     "yaml"
     "zlib"
@@ -55,7 +54,11 @@ let
     #"stemmer"  -- not nice to package yet (no versioning, no makefile, no shared libs).
     #"valgrind" -- mongodb only requires valgrind.h, which is vendored in the source.
     #"wiredtiger"
-  ] ++ lib.optionals stdenv.isLinux [ "tcmalloc" ];
+  ] ++ lib.optionals stdenv.isLinux [
+    "tcmalloc"
+  ] ++ lib.optionals (lib.versionOlder version "7.0") [
+    "pcre"
+  ];
   inherit (lib) systems subtractLists;
 
 in stdenv.mkDerivation rec {
@@ -72,7 +75,9 @@ in stdenv.mkDerivation rec {
   nativeBuildInputs = [
     scons
     python
-  ] ++ lib.optional stdenv.isLinux net-snmp;
+  ] ++ lib.optionals stdenv.isLinux [
+    net-snmp
+  ];
 
   buildInputs = [
     boost
@@ -85,10 +90,15 @@ in stdenv.mkDerivation rec {
     pcre-cpp
     sasl
     snappy
+    xz
     zlib
-  ] ++ lib.optionals stdenv.isDarwin [ Security CoreFoundation cctools ]
-  ++ lib.optional stdenv.isLinux net-snmp
-  ++ [ xz ];
+  ] ++ lib.optionals stdenv.isDarwin [
+    Security
+    CoreFoundation
+    cctools
+  ] ++ lib.optionals stdenv.isLinux [
+    net-snmp
+  ];
 
   # MongoDB keeps track of its build parameters, which tricks nix into
   # keeping dependencies to build inputs in the final output.
@@ -122,6 +132,7 @@ in stdenv.mkDerivation rec {
     "-Wno-unused-command-line-argument";
 
   sconsFlags = [
+    "--linker=gold"
     "--release"
     "--ssl"
     #"--rocksdb" # Don't have this packaged yet
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f038510a9820..20d9b6d7a683 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25586,6 +25586,19 @@ with pkgs;
       if stdenv.cc.isClang then llvmPackages.stdenv else stdenv;
   };
 
+  mongodb-7_0 = darwin.apple_sdk_11_0.callPackage ../servers/nosql/mongodb/7.0.nix {
+    sasl = cyrus_sasl;
+    boost = boost.override { enableShared = false; };
+    inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
+    stdenv = if stdenv.isDarwin then
+      darwin.apple_sdk_11_0.stdenv.override (old: {
+        hostPlatform = old.hostPlatform // { darwinMinVersion = "10.14"; };
+        buildPlatform = old.buildPlatform // { darwinMinVersion = "10.14"; };
+        targetPlatform = old.targetPlatform // { darwinMinVersion = "10.14"; };
+      }) else
+      if stdenv.cc.isClang then llvmPackages.stdenv else gcc11Stdenv;
+  };
+
   immudb = callPackage ../servers/nosql/immudb { };
 
   influxdb = callPackage ../servers/nosql/influxdb { };
