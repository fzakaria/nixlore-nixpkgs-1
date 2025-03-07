From: "Benno Bielmeier" <nix@bbenno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firebird_{3,4}: refactor packaging
Date: Fri, 07 Mar 2025 06:35:01 +0000
Message-ID: <387811.patch.e3bdad38b719@nixpkgs.nixlore.dev>
In-Reply-To: <387811@nixpkgs.nixlore.dev>
References: <387811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387811/commits/e3bdad38b71907edd70a421ad56f083f10bad29c
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/firebird/3.nix       |   4 ++
 pkgs/servers/firebird/4.nix       |   4 ++
 pkgs/servers/firebird/default.nix | 112 ++++-------------------------
 pkgs/servers/firebird/generic.nix | 114 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |   7 +-
 5 files changed, 136 insertions(+), 105 deletions(-)
 create mode 100644 pkgs/servers/firebird/3.nix
 create mode 100644 pkgs/servers/firebird/4.nix
 create mode 100644 pkgs/servers/firebird/generic.nix

diff --git a/pkgs/servers/firebird/3.nix b/pkgs/servers/firebird/3.nix
new file mode 100644
index 000000000000..846f66a5ddf2
--- /dev/null
+++ b/pkgs/servers/firebird/3.nix
@@ -0,0 +1,4 @@
+import ./generic.nix {
+  version = "3.0.10";
+  hash = "sha256-PT2b3989n/7xLGNREWinEey9SGnAXShITdum+yiFlHY=";
+}
diff --git a/pkgs/servers/firebird/4.nix b/pkgs/servers/firebird/4.nix
new file mode 100644
index 000000000000..de07239c6852
--- /dev/null
+++ b/pkgs/servers/firebird/4.nix
@@ -0,0 +1,4 @@
+import ./generic.nix {
+  version = "4.0.2";
+  hash = "sha256-hddW/cozboGw693q4k5f4+x9ccQFWFytXPUaBVkFnL4=";
+}
diff --git a/pkgs/servers/firebird/default.nix b/pkgs/servers/firebird/default.nix
index dca4bf5146d1..c35f51d28b7c 100644
--- a/pkgs/servers/firebird/default.nix
+++ b/pkgs/servers/firebird/default.nix
@@ -1,103 +1,15 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  libedit,
-  autoreconfHook271,
-  zlib,
-  unzip,
-  libtommath,
-  libtomcrypt,
-  icu73,
-  superServer ? false,
-}:
-
+pkgs:
 let
-  base = {
-    pname = "firebird";
-
-    meta = with lib; {
-      description = "SQL relational database management system";
-      downloadPage = "https://github.com/FirebirdSQL/firebird/";
-      homepage = "https://firebirdsql.org/";
-      changelog = "https://github.com/FirebirdSQL/firebird/blob/master/CHANGELOG.md";
-      license = [
-        "IDPL"
-        "Interbase-1.0"
-      ];
-      platforms = platforms.linux;
-      maintainers = with maintainers; [
-        bbenno
-        marcweber
-      ];
-    };
-
-    nativeBuildInputs = [ autoreconfHook271 ];
-
-    buildInputs = [
-      libedit
-      icu73
-    ];
-
-    LD_LIBRARY_PATH = lib.makeLibraryPath [ icu73 ];
-
-    configureFlags = [
-      "--with-system-editline"
-    ] ++ (lib.optional superServer "--enable-superserver");
-
-    installPhase = ''
-      runHook preInstall
-      mkdir -p $out
-      cp -r gen/Release/firebird/* $out
-      runHook postInstall
-    '';
-
-  };
+  inherit (pkgs) callPackage;
 in
-rec {
-  firebird_3 = stdenv.mkDerivation (
-    base
-    // rec {
-      version = "3.0.12";
-
-      src = fetchFromGitHub {
-        owner = "FirebirdSQL";
-        repo = "firebird";
-        rev = "v${version}";
-        hash = "sha256-po8tMrOahfwayVXa7Eadr9+ZEmZizHlCmxi094cOJSY=";
-      };
-
-      buildInputs = base.buildInputs ++ [
-        zlib
-        libtommath
-      ];
-
-      meta = base.meta // {
-        platforms = [ "x86_64-linux" ];
-      };
-    }
-  );
-
-  firebird_4 = stdenv.mkDerivation (
-    base
-    // rec {
-      version = "4.0.5";
-
-      src = fetchFromGitHub {
-        owner = "FirebirdSQL";
-        repo = "firebird";
-        rev = "v${version}";
-        hash = "sha256-OxkPpmnYTl65ns+hKHJd5IAPUiMj0g3HUpyRpwDNut8=";
-      };
-
-      nativeBuildInputs = base.nativeBuildInputs ++ [ unzip ];
-      buildInputs = base.buildInputs ++ [
-        zlib
-        libtommath
-        libtomcrypt
-      ];
-    }
-  );
-
-  firebird = firebird_4;
+{
+  firebird_3 = callPackage ./3.nix {
+    # not working with autoreconfHook
+    autoreconfHook = pkgs.autoreconfHook271;
+    icu = pkgs.icu73;
+  };
+  firebird_4 = callPackage ./4.nix {
+    autoreconfHook = pkgs.autoreconfHook271;
+    icu = pkgs.icu73;
+  };
 }
diff --git a/pkgs/servers/firebird/generic.nix b/pkgs/servers/firebird/generic.nix
new file mode 100644
index 000000000000..cd0cda2bcdf3
--- /dev/null
+++ b/pkgs/servers/firebird/generic.nix
@@ -0,0 +1,114 @@
+{
+  version,
+  hash,
+  rev ? "v${version}",
+  buildInputs ? [ ],
+}:
+
+(
+  {
+    lib,
+    stdenv,
+    fetchFromGitHub,
+    autoreconfHook,
+    icu,
+    libedit,
+    libtomcrypt,
+    libtommath,
+    unzip,
+    zlib,
+    superServer ? false,
+  }:
+
+  let
+    extraBuildInputs = [
+      libtomcrypt
+    ];
+    isVersion = v: (lib.versions.major version) == v;
+  in
+  stdenv.mkDerivation {
+    pname = "firebird";
+    inherit version;
+
+    src = fetchFromGitHub {
+      owner = "FirebirdSQL";
+      repo = "firebird";
+      inherit hash;
+      rev = "v${version}";
+    };
+
+    nativeBuildInputs = [ autoreconfHook ];
+    buildInputs = [
+      libedit
+      icu
+      libtommath
+      zlib
+    ] ++ lib.optionals (isVersion "4") extraBuildInputs;
+
+    LD_LIBRARY_PATH = lib.makeLibraryPath [ icu ];
+    #postInstall = ''
+    #  wrapProgram "$out/gen/Release/firebird/bin/isql"
+    #''
+
+    configureFlags =
+      [
+        "--with-system-editline"
+      ]
+      ++ lib.optional (!isVersion "3") "--with-system-icu"
+      ++ (lib.optional superServer "--enable-superserver");
+
+    #enableParallelBuilding = false;
+
+    installTargets = [ "buildTarDir" ];
+    installFlags = [ "-C gen -f Makefile.install" ];
+
+    #installPhase = ''
+    #  runHook preInstall
+
+    #  cd gen/Release/firebird/
+
+    #  rm firebird.log
+    #  rm bin/*.sh
+    #  rm -rf examples/
+
+    #  mkdir -p "$out/bin"
+    #  # bin
+    #  mv bin/gbak "$out/bin"
+    #  mv bin/gfix "$out/bin"
+    #  mv bin/gpre "$out/bin"
+    #  mv bin/gsec "$out/bin"
+    #  mv bin/nbackukp "$out/bin"
+    #  mv bin/gsplit "$out/bin"
+    #  mv bin/gstat "$out/bin"
+    #  mv bin/fbsvcmgr "$out/bin"
+    #  mv bin/fbtracemgr "$out/bin"
+    #  mv bin/isql "$out/bin"
+    #  mv bin/qli "$out/bin"
+    #  # sbin
+    #  mv bin/firebird "$out/bin"
+    #  mv bin/fbguard "$out/bin"
+    #  mv bin/fb_lock_print "$out/bin"
+
+    #  mkdir -p "$out"
+    #  mv * "$out"
+
+    #  runHook postInstall
+    #'';
+
+    meta = {
+      description = "SQL relational database management system";
+      downloadPage = "https://github.com/FirebirdSQL/firebird/";
+      homepage = "https://firebirdsql.org/";
+      changelog = "https://github.com/FirebirdSQL/firebird/blob/master/CHANGELOG.md";
+      license = [
+        "IDPL"
+        "Interbase-1.0"
+      ];
+      platforms = lib.platforms.linux;
+      maintainers = with lib.maintainers; [
+        bbenno
+        marcweber
+      ];
+    };
+  }
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f2c1dbde6923..d0fc3d4561a9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10221,11 +10221,8 @@ with pkgs;
 
   felix_remoteshell = callPackage ../servers/felix/remoteshell.nix { };
 
-  inherit (callPackages ../servers/firebird { })
-    firebird_4
-    firebird_3
-    firebird
-    ;
+  inherit (import ../servers/firebird pkgs) firebird_4 firebird_3;
+  firebird = firebird_4;
 
   freshrss = callPackage ../servers/web-apps/freshrss { };
   freshrss-extensions = recurseIntoAttrs (callPackage ../servers/web-apps/freshrss/extensions { });
