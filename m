From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] ncdu: move to by-name
Date: Sun, 01 Jun 2025 01:23:49 +0000
Message-ID: <412795.patch.e53cbb8d6aad@nixpkgs.nixlore.dev>
In-Reply-To: <412795@nixpkgs.nixlore.dev>
References: <412795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412795/commits/e53cbb8d6aad1ee00f013e2e817867f1d1f3dec5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0055175761885d116b7805c3e4845ab52038484b)
---
 pkgs/by-name/nc/ncdu/1.nix       | 34 ++++++++++++++++++
 pkgs/by-name/nc/ncdu/package.nix | 62 ++++++++++++++++++++++++++++++++
 pkgs/tools/misc/ncdu/1.nix       | 34 ------------------
 pkgs/tools/misc/ncdu/default.nix | 62 --------------------------------
 pkgs/top-level/all-packages.nix  |  4 +--
 5 files changed, 97 insertions(+), 99 deletions(-)
 create mode 100644 pkgs/by-name/nc/ncdu/1.nix
 create mode 100644 pkgs/by-name/nc/ncdu/package.nix
 delete mode 100644 pkgs/tools/misc/ncdu/1.nix
 delete mode 100644 pkgs/tools/misc/ncdu/default.nix

diff --git a/pkgs/by-name/nc/ncdu/1.nix b/pkgs/by-name/nc/ncdu/1.nix
new file mode 100644
index 000000000000..b4f3de7afabf
--- /dev/null
+++ b/pkgs/by-name/nc/ncdu/1.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  ncurses,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ncdu";
+  version = "1.22";
+
+  src = fetchurl {
+    url = "https://dev.yorhel.nl/download/ncdu-${finalAttrs.version}.tar.gz";
+    sha256 = "sha256-CtbAltwE1RIFgRBHYMAbj06X1BkdbJ73llT6PGkaF2s=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ ncurses ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Disk usage analyzer with an ncurses interface";
+    homepage = "https://dev.yorhel.nl/ncdu";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ pSub ];
+    mainProgram = "ncdu";
+  };
+})
diff --git a/pkgs/by-name/nc/ncdu/package.nix b/pkgs/by-name/nc/ncdu/package.nix
new file mode 100644
index 000000000000..1bcecae210ba
--- /dev/null
+++ b/pkgs/by-name/nc/ncdu/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  ncurses,
+  pkg-config,
+  zig_0_14,
+  zstd,
+  installShellFiles,
+  versionCheckHook,
+  testers,
+  pie ? stdenv.hostPlatform.isDarwin,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ncdu";
+  version = "2.8.2";
+
+  src = fetchurl {
+    url = "https://dev.yorhel.nl/download/ncdu-${finalAttrs.version}.tar.gz";
+    hash = "sha256-Ai+nZdNaeXl6zcgMgxcH30PJo7pg0a4+bqTMG3osAT0=";
+  };
+
+  nativeBuildInputs = [
+    zig_0_14.hook
+    installShellFiles
+    pkg-config
+  ];
+
+  buildInputs = [
+    ncurses
+    zstd
+  ];
+
+  zigBuildFlags = lib.optional pie "-Dpie=true";
+
+  postInstall = ''
+    installManPage ncdu.1
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+  };
+
+  meta = {
+    homepage = "https://dev.yorhel.nl/ncdu";
+    description = "Disk usage analyzer with an ncurses interface";
+    changelog = "https://dev.yorhel.nl/ncdu/changes2";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      pSub
+      rodrgz
+    ];
+    inherit (zig_0_14.meta) platforms;
+    mainProgram = "ncdu";
+  };
+})
diff --git a/pkgs/tools/misc/ncdu/1.nix b/pkgs/tools/misc/ncdu/1.nix
deleted file mode 100644
index b4f3de7afabf..000000000000
--- a/pkgs/tools/misc/ncdu/1.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  ncurses,
-  versionCheckHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "ncdu";
-  version = "1.22";
-
-  src = fetchurl {
-    url = "https://dev.yorhel.nl/download/ncdu-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-CtbAltwE1RIFgRBHYMAbj06X1BkdbJ73llT6PGkaF2s=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [ ncurses ];
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
-
-  meta = {
-    description = "Disk usage analyzer with an ncurses interface";
-    homepage = "https://dev.yorhel.nl/ncdu";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ pSub ];
-    mainProgram = "ncdu";
-  };
-})
diff --git a/pkgs/tools/misc/ncdu/default.nix b/pkgs/tools/misc/ncdu/default.nix
deleted file mode 100644
index 1bcecae210ba..000000000000
--- a/pkgs/tools/misc/ncdu/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  ncurses,
-  pkg-config,
-  zig_0_14,
-  zstd,
-  installShellFiles,
-  versionCheckHook,
-  testers,
-  pie ? stdenv.hostPlatform.isDarwin,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "ncdu";
-  version = "2.8.2";
-
-  src = fetchurl {
-    url = "https://dev.yorhel.nl/download/ncdu-${finalAttrs.version}.tar.gz";
-    hash = "sha256-Ai+nZdNaeXl6zcgMgxcH30PJo7pg0a4+bqTMG3osAT0=";
-  };
-
-  nativeBuildInputs = [
-    zig_0_14.hook
-    installShellFiles
-    pkg-config
-  ];
-
-  buildInputs = [
-    ncurses
-    zstd
-  ];
-
-  zigBuildFlags = lib.optional pie "-Dpie=true";
-
-  postInstall = ''
-    installManPage ncdu.1
-  '';
-
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-  doInstallCheck = true;
-
-  passthru.tests.version = testers.testVersion {
-    package = finalAttrs.finalPackage;
-  };
-
-  meta = {
-    homepage = "https://dev.yorhel.nl/ncdu";
-    description = "Disk usage analyzer with an ncurses interface";
-    changelog = "https://dev.yorhel.nl/ncdu/changes2";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      pSub
-      rodrgz
-    ];
-    inherit (zig_0_14.meta) platforms;
-    mainProgram = "ncdu";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1069f167b163..0c6396a3f6c6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13569,9 +13569,7 @@ with pkgs;
 
   mythtv = libsForQt5.callPackage ../applications/video/mythtv { };
 
-  ncdu = callPackage ../tools/misc/ncdu { };
-
-  ncdu_1 = callPackage ../tools/misc/ncdu/1.nix { };
+  ncdu_1 = callPackage ../by-name/nc/ncdu/1.nix { };
 
   notepadqq = libsForQt5.callPackage ../applications/editors/notepadqq { };
 
