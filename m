From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] nodejs: fix content addressed build
Date: Wed, 14 Aug 2024 16:41:05 +0000
Message-ID: <334662.patch.0cc2ff6dc8fa@nixpkgs.nixlore.dev>
In-Reply-To: <334662@nixpkgs.nixlore.dev>
References: <334662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334662/commits/0cc2ff6dc8fa818f8608d989da65f153a145f5ec
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change removes "out" reference from bin/node that was causing
issues with V8 snapshot checksums after rewrite to CA output path.

Verified by manually setting the following attributes in buildNode:

      __contentAddressed = true;
      outputHashAlgo = "sha256";
      outputHashMode = "nar";
---
 pkgs/development/web/nodejs/default.nix       | 73 +++++++++++--------
 .../patches/configure-remove-expanduser.patch | 16 ++++
 2 files changed, 58 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/development/web/nodejs/patches/configure-remove-expanduser.patch

diff --git a/pkgs/development/web/nodejs/default.nix b/pkgs/development/web/nodejs/default.nix
index 21b85099bcc3..36a86b7901e7 100644
--- a/pkgs/development/web/nodejs/default.nix
+++ b/pkgs/development/web/nodejs/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchurl,
   callPackage,
-  writeScript,
   runCommand,
   buildPackages,
   testers,
@@ -156,15 +155,21 @@ let
       __structuredAttrs = true;
 
       outputChecks = {
-        out.disallowedReferences = [
-          "include"
-          "dev"
-          "libv8"
-          openssl.dev
-          zlib.dev
-          libuv.dev
-          icu.dev
-        ];
+        out.disallowedReferences =
+          lib.optionals finalAttrs.slim [
+            # Slim build does not have lib/node_modules and hence there should be
+            # no self-references.
+            "out"
+          ]
+          ++ [
+            "include"
+            "dev"
+            "libv8"
+            openssl.dev
+            zlib.dev
+            libuv.dev
+            icu.dev
+          ];
 
         libv8.disallowedReferences = [
           "out"
@@ -227,12 +232,13 @@ let
       # ninja’s setup hook to override default stdenv phases.
       dontUseNinjaBuild = true;
       dontUseNinjaCheck = true;
-      dontUseNinjaInstall = true;
 
+      # Configure script is compatible with autoconf-style output flags.
       setOutputFlags = false;
 
       configureFlags =
         [
+          "--prefix=" # see patches/configure-remove-expanduser.patch
           "--ninja"
           "--shared-openssl"
           "--shared-zlib"
@@ -259,26 +265,14 @@ let
           "--without-corepack"
         ];
 
-      configurePlatforms = [ ];
-
-      dontDisableStatic = true;
-
-      configureScript = writeScript "nodejs-configure" ''
-        exec ${python.executable} configure.py "$@"
+      configurePhase = ''
+        runHook preConfigure
+        ${python.executable} configure.py "''${configureFlags[@]}"
+        runHook postConfigure
       '';
 
       enableParallelBuilding = true;
 
-      # Don't allow enabling content addressed conversion as `nodejs`
-      # checksums it's image before conversion happens and image loading
-      # breaks:
-      #   $ nix build -f. nodejs --arg config '{ contentAddressedByDefault = true; }'
-      #   $ ./result/bin/node
-      #   Check failed: VerifyChecksum(blob).
-      __contentAddressed = false;
-
-      setupHook = ./setup-hook.sh;
-
       __darwinAllowLocalNetworking = true; # for tests
 
       doCheck = canExecute;
@@ -366,15 +360,24 @@ let
           }"
         ];
 
-      postInstall =
+      installFlags = [
+        "--dest-dir=${placeholder "out"}"
+        "--prefix="
+      ];
+
+      installPhase =
         ''
-          HOST_PATH=$out/bin patchShebangs --host $out
+          runHook preInstall
+          ${python.executable} tools/install.py install "''${installFlags[@]}"
         ''
+        # TODO: use emulator to generate node completion if we cannot execute
+        # host platform binaries.
         + lib.optionalString canExecute ''
-          $out/bin/node --completion-bash >node.bash
+          "$out"/bin/node --completion-bash >node.bash
           installShellCompletion node.bash
         ''
         + lib.optionalString (!finalAttrs.slim) ''
+          HOST_PATH=$out/bin patchShebangs --host $out/lib/node_modules
           installShellCompletion --cmd npm \
             "$out"/lib/node_modules/npm/lib/utils/completion.fish \
             --bash "$out"/lib/node_modules/npm/lib/utils/completion.sh
@@ -385,7 +388,10 @@ let
         # instead update v8 package in Nixpkgs.
         # TODO: remove after v8 package is up-to-date and there are no users of
         # libv8 output in Nixpkgs.
-        + builtins.readFile ./libv8.sh;
+        + builtins.readFile ./libv8.sh
+        + ''
+          runHook postInstall
+        '';
 
       # Do not use _multioutDevs to avoid pre-fixup hook moving stuff from
       # libv8 output.
@@ -394,6 +400,8 @@ let
         moveToOutput include/node "''${!outputInclude}"
       '';
 
+      setupHook = ./setup-hook.sh;
+
       passthru.tests = {
         version = testers.testVersion {
           package = finalAttrs.finalPackage;
@@ -482,6 +490,7 @@ in
     patches = [
       ./patches/configure-emulator-node18.patch
       ./patches/configure-armv6-vfpv2.patch
+      ./patches/configure-remove-expanduser.patch
       ./patches/pkgconf-remove-references.patch
       ./patches/cause-segfault-optnone.patch
       ./patches/disable-darwin-v8-system-instrumentation.patch
@@ -507,6 +516,7 @@ in
       ./patches/configure-emulator.patch
       ./patches/configure-armv6-vfpv2.patch
       ./patches/pkgconf-remove-references.patch
+      ./patches/configure-remove-expanduser.patch
       ./patches/cause-segfault-optnone.patch
       ./patches/disable-darwin-v8-system-instrumentation-node19.patch
       ./patches/bypass-darwin-xcrun-node16.patch
@@ -528,6 +538,7 @@ in
     patches = [
       ./patches/configure-emulator.patch
       ./patches/configure-armv6-vfpv2.patch
+      ./patches/configure-remove-expanduser.patch
       ./patches/pkgconf-remove-references.patch
       ./patches/cause-segfault-optnone.patch
       ./patches/disable-darwin-v8-system-instrumentation-node19.patch
diff --git a/pkgs/development/web/nodejs/patches/configure-remove-expanduser.patch b/pkgs/development/web/nodejs/patches/configure-remove-expanduser.patch
new file mode 100644
index 000000000000..4fb8c1e4e0d1
--- /dev/null
+++ b/pkgs/development/web/nodejs/patches/configure-remove-expanduser.patch
@@ -0,0 +1,16 @@
+Node.js does not use prefix or node_prefix at runtime unless
+--use-prefix-to-find-headers is set when running configure.py, in which
+case node-gyp uses it to find headers. We do not set this flag when
+building Node.js, so we might as well set prefix to an empty string.
+This patch is needed because str(pathlib.Path('')) == '.' in Python.
+
+--- a/configure.py
++++ b/configure.py
+@@ -985,7 +985,4 @@ parser.add_argument('--clang-cl',
+ (options, args) = parser.parse_known_args()
+ 
+-# Expand ~ in the install prefix now, it gets written to multiple files.
+-options.prefix = str(Path(options.prefix or '').expanduser())
+-
+ # set up auto-download list
+ auto_downloads = nodedownload.parse(options.download_list)
