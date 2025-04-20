From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] alan_2: move to by-name
Date: Sun, 20 Apr 2025 03:18:15 +0000
Message-ID: <400242.patch.f5d30316a7be@nixpkgs.nixlore.dev>
In-Reply-To: <400242@nixpkgs.nixlore.dev>
References: <400242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400242/commits/f5d30316a7be7796fb3509f4942f69026b1e1cd0
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alan_2/package.nix    | 48 +++++++++++++++++++++++++++
 pkgs/development/compilers/alan/2.nix | 48 ---------------------------
 pkgs/top-level/all-packages.nix       |  2 --
 3 files changed, 48 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/al/alan_2/package.nix
 delete mode 100644 pkgs/development/compilers/alan/2.nix

diff --git a/pkgs/by-name/al/alan_2/package.nix b/pkgs/by-name/al/alan_2/package.nix
new file mode 100644
index 000000000000..fe6530446584
--- /dev/null
+++ b/pkgs/by-name/al/alan_2/package.nix
@@ -0,0 +1,48 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation {
+  pname = "alan2";
+  version = "2.8.7";
+
+  src = fetchFromGitHub {
+    owner = "alan-if";
+    repo = "alan";
+    rev = "71f23ec79f7f5d66aa5ae9fd3f9b8dae41a89f15";
+    hash = "sha256-lqrMnfANgQtXTAmzxzHaJMAyqHNOdrerjtrs8LGd0hg=";
+  };
+
+  makefile = "Makefile.unix";
+
+  env.NIX_CFLAGS_COMPILE = toString [
+    # Add a workaround for -fno-common toolchains like upstream gcc-10.
+    # alan-3 is already fixed, but the backport is nontrivial.
+    "-fcommon"
+    # smScSema.c:142:11: error: assignment to 'unsigned char *' from incompatible pointer type 'unsigned char **' [-Wincompatible-pointer-types]
+    "-Wno-error=incompatible-pointer-types"
+    # smScSema.c:183:10: error: implicit declaration of function 'read'; did you mean 'fread'? [-Wimplicit-function-declaration]
+    "-Wno-error=implicit-function-declaration"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/alan2
+    cp compiler/alan $out/bin/alan2
+    cp interpreter/arun $out/bin/arun2
+    cp alan.readme ChangeLog $out/share/alan2
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://www.alanif.se/";
+    description = "Alan interactive fiction language (legacy version)";
+    license = lib.licenses.artistic2;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ neilmayhew ];
+  };
+}
diff --git a/pkgs/development/compilers/alan/2.nix b/pkgs/development/compilers/alan/2.nix
deleted file mode 100644
index fe6530446584..000000000000
--- a/pkgs/development/compilers/alan/2.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-}:
-
-stdenv.mkDerivation {
-  pname = "alan2";
-  version = "2.8.7";
-
-  src = fetchFromGitHub {
-    owner = "alan-if";
-    repo = "alan";
-    rev = "71f23ec79f7f5d66aa5ae9fd3f9b8dae41a89f15";
-    hash = "sha256-lqrMnfANgQtXTAmzxzHaJMAyqHNOdrerjtrs8LGd0hg=";
-  };
-
-  makefile = "Makefile.unix";
-
-  env.NIX_CFLAGS_COMPILE = toString [
-    # Add a workaround for -fno-common toolchains like upstream gcc-10.
-    # alan-3 is already fixed, but the backport is nontrivial.
-    "-fcommon"
-    # smScSema.c:142:11: error: assignment to 'unsigned char *' from incompatible pointer type 'unsigned char **' [-Wincompatible-pointer-types]
-    "-Wno-error=incompatible-pointer-types"
-    # smScSema.c:183:10: error: implicit declaration of function 'read'; did you mean 'fread'? [-Wimplicit-function-declaration]
-    "-Wno-error=implicit-function-declaration"
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin $out/share/alan2
-    cp compiler/alan $out/bin/alan2
-    cp interpreter/arun $out/bin/arun2
-    cp alan.readme ChangeLog $out/share/alan2
-
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://www.alanif.se/";
-    description = "Alan interactive fiction language (legacy version)";
-    license = lib.licenses.artistic2;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ neilmayhew ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dd67fee295a4..acab188bb29e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5803,8 +5803,6 @@ with pkgs;
     jdk = jdk8;
   };
 
-  alan_2 = callPackage ../development/compilers/alan/2.nix { };
-
   armips = callPackage ../development/compilers/armips {
     stdenv = gcc10Stdenv;
   };
