From: "Alexander" <blue.coral070@slmails.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.xeddsa: init at 1.1.0
Date: Wed, 30 Apr 2025 05:27:41 +0000
Message-ID: <402972.patch.726d7ab9d134@nixpkgs.nixlore.dev>
In-Reply-To: <402972@nixpkgs.nixlore.dev>
References: <402972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402972/commits/726d7ab9d1349e5524a0bfb1ab7faa0affb0d564
X-GitHub-Login: Rodev007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxeddsa/package.nix         | 39 +++++++++++++
 .../libraries/libxeddsa/default.nix           | 39 -------------
 .../python-modules/xeddsa/default.nix         | 55 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/python-packages.nix            |  2 +
 5 files changed, 96 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/by-name/li/libxeddsa/package.nix
 delete mode 100644 pkgs/development/libraries/libxeddsa/default.nix
 create mode 100644 pkgs/development/python-modules/xeddsa/default.nix

diff --git a/pkgs/by-name/li/libxeddsa/package.nix b/pkgs/by-name/li/libxeddsa/package.nix
new file mode 100644
index 000000000000..7b33a5a3f02a
--- /dev/null
+++ b/pkgs/by-name/li/libxeddsa/package.nix
@@ -0,0 +1,39 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  gitUpdater,
+  cmake,
+  libsodium,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libxeddsa";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "Syndace";
+    repo = "libxeddsa";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kdy+S51nQstRFGw5mIW3TW+WBNynHLpmFC1t6Mc02K4=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ libsodium ];
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  meta = {
+    description = "Toolkit around Curve25519 and Ed25519 key pairs";
+    homepage = "https://github.com/Syndace/libxeddsa";
+    changelog = "https://github.com/Syndace/libxeddsa/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    teams = with lib.teams; [ ngi ];
+    maintainers = with lib.maintainers; [ ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/development/libraries/libxeddsa/default.nix b/pkgs/development/libraries/libxeddsa/default.nix
deleted file mode 100644
index 94375ee932b2..000000000000
--- a/pkgs/development/libraries/libxeddsa/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  gitUpdater,
-  cmake,
-  libsodium,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libxeddsa";
-  version = "2.0.0";
-
-  src = fetchFromGitHub {
-    owner = "Syndace";
-    repo = "libxeddsa";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-kdy+S51nQstRFGw5mIW3TW+WBNynHLpmFC1t6Mc02K4=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [ cmake ];
-
-  buildInputs = [ libsodium ];
-
-  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
-
-  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
-
-  meta = {
-    description = "Toolkit around Curve25519 and Ed25519 key pairs";
-    homepage = "https://github.com/Syndace/libxeddsa";
-    changelog = "https://github.com/Syndace/libxeddsa/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    teams = with lib.teams; [ ngi ];
-    maintainers = with lib.maintainers; [ axler1 ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/development/python-modules/xeddsa/default.nix b/pkgs/development/python-modules/xeddsa/default.nix
new file mode 100644
index 000000000000..fba8c0793e66
--- /dev/null
+++ b/pkgs/development/python-modules/xeddsa/default.nix
@@ -0,0 +1,55 @@
+{
+  buildPythonPackage,
+  lib,
+  fetchFromGitHub,
+  setuptools,
+  cffi,
+  libsodium,
+  libxeddsa,
+  pytestCheckHook,
+  nix-update-script,
+}:
+
+buildPythonPackage rec {
+  pname = "xeddsa";
+  version = "1.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Syndace";
+    repo = "python-xeddsa";
+    tag = "v${version}";
+    hash = "sha256-636zsJXD8EtLDXMIkJTON0g3sg0EPrMzcfR7SUrURac=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools<74" "setuptools"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  build-system = [ setuptools ];
+
+  buildInputs = [
+    libsodium
+    libxeddsa
+  ];
+
+  dependencies = [ cffi ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "xeddsa" ];
+
+  meta = {
+    description = "Python bindings to libxeddsa";
+    homepage = "https://github.com/Syndace/python-xeddsa";
+    changelog = "https://github.com/Syndace/python-xeddsa/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    teams = with lib.teams; [ ngi ];
+    maintainers = with lib.maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 22644c9b1be9..7ed2cc6e0e2e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10284,8 +10284,6 @@ with pkgs;
   };
   libxcrypt-legacy = libxcrypt.override { enableHashes = "all"; };
 
-  libxeddsa = callPackage ../development/libraries/libxeddsa { };
-
   libxkbcommon = libxkbcommon_8;
   libxml2 = callPackage ../development/libraries/libxml2 {
     python = python3;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e1419c3fe8f7..7b5616343fa1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19085,6 +19085,8 @@ self: super: with self; {
 
   xdxf2html = callPackage ../development/python-modules/xdxf2html { };
 
+  xeddsa = toPythonModule (callPackage ../development/python-modules/xeddsa { });
+
   xen = toPythonModule (pkgs.xen.override { python3Packages = self; });
 
   xformers = callPackage ../development/python-modules/xformers { };
