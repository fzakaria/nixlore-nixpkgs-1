From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.zc-buildout: refactor
Date: Mon, 30 Dec 2024 16:39:55 +0000
Message-ID: <369447.patch.f632dcd105f7@nixpkgs.nixlore.dev>
In-Reply-To: <369447@nixpkgs.nixlore.dev>
References: <369447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369447/commits/f632dcd105f70d91ecd7f49f5be7a46574415c8c
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/buildout/default.nix       | 39 -------------------
 .../python-modules/zc-buildout/default.nix    | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 40 insertions(+), 40 deletions(-)
 delete mode 100644 pkgs/development/python-modules/buildout/default.nix
 create mode 100644 pkgs/development/python-modules/zc-buildout/default.nix

diff --git a/pkgs/development/python-modules/buildout/default.nix b/pkgs/development/python-modules/buildout/default.nix
deleted file mode 100644
index b2197c501758..000000000000
--- a/pkgs/development/python-modules/buildout/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  buildPythonPackage,
-  fetchFromGitHub,
-  lib,
-  pip,
-  setuptools,
-  wheel,
-}:
-
-buildPythonPackage rec {
-  pname = "zc-buildout";
-  version = "3.3";
-
-  src = fetchFromGitHub {
-    owner = "buildout";
-    repo = "buildout";
-    tag = version;
-    hash = "sha256-o/iMCc8Jf+jNCHu3OnbCxD+oukoH/b7SUsdm6traO7k=";
-  };
-
-  propagatedBuildInputs = [
-    setuptools
-    pip
-    wheel
-  ];
-
-  doCheck = false; # Missing package & BLOCKED on "zc.recipe.egg"
-
-  pythonImportsCheck = [ "zc.buildout" ];
-
-  meta = with lib; {
-    description = "Software build and configuration system";
-    mainProgram = "buildout";
-    downloadPage = "https://github.com/buildout/buildout";
-    homepage = "https://www.buildout.org";
-    license = licenses.zpl21;
-    maintainers = with maintainers; [ gotcha ];
-  };
-}
diff --git a/pkgs/development/python-modules/zc-buildout/default.nix b/pkgs/development/python-modules/zc-buildout/default.nix
new file mode 100644
index 000000000000..fa947a007b2a
--- /dev/null
+++ b/pkgs/development/python-modules/zc-buildout/default.nix
@@ -0,0 +1,39 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  pip,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "zc-buildout";
+  version = "3.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "buildout";
+    repo = "buildout";
+    tag = version;
+    hash = "sha256-o/iMCc8Jf+jNCHu3OnbCxD+oukoH/b7SUsdm6traO7k=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ pip ];
+
+  doCheck = false; # Missing package & BLOCKED on "zc.recipe.egg"
+
+  pythonImportsCheck = [ "zc.buildout" ];
+
+  pythonNamespaces = [ "zc" ];
+
+  meta = {
+    description = "Software build and configuration system";
+    mainProgram = "buildout";
+    downloadPage = "https://github.com/buildout/buildout";
+    homepage = "https://www.buildout.org";
+    license = lib.licenses.zpl21;
+    maintainers = with lib.maintainers; [ gotcha ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 67e850576181..3587848deb2f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18368,7 +18368,7 @@ self: super: with self; {
 
   zarr = callPackage ../development/python-modules/zarr { };
 
-  zc-buildout = callPackage ../development/python-modules/buildout { };
+  zc-buildout = callPackage ../development/python-modules/zc-buildout { };
 
   zc-lockfile = callPackage ../development/python-modules/zc-lockfile { };
 
