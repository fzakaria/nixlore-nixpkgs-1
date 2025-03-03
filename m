From: =?utf-8?q?Robert_Sch=C3=BCtz?= <github@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "python313Packages.aiosseclient: init at 0.1.3"
Date: Mon, 03 Mar 2025 16:57:34 +0000
Message-ID: <386787.patch.0269f61dbafa@nixpkgs.nixlore.dev>
In-Reply-To: <386787@nixpkgs.nixlore.dev>
References: <386787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386787/commits/0269f61dbafadb06ece56c9e8bd7f242c187480b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiosseclient/default.nix   | 37 -------------------
 pkgs/top-level/python-packages.nix            |  2 -
 2 files changed, 39 deletions(-)
 delete mode 100644 pkgs/development/python-modules/aiosseclient/default.nix

diff --git a/pkgs/development/python-modules/aiosseclient/default.nix b/pkgs/development/python-modules/aiosseclient/default.nix
deleted file mode 100644
index eddfa0841b48..000000000000
--- a/pkgs/development/python-modules/aiosseclient/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  aiohttp,
-}:
-
-buildPythonPackage rec {
-  pname = "aiosseclient";
-  version = "0.1.3";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "ebraminio";
-    repo = "aiosseclient";
-    rev = version;
-    hash = "sha256-T97HmO53w1zNpASPU+LRcnqtnQVqPWtlOXycpBw4WmY=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ aiohttp ];
-
-  # Test requires network access
-  doCheck = false;
-
-  pythonImportsCheck = [ "aiosseclient" ];
-
-  meta = {
-    description = "Asynchronous Server Side Events (SSE) client";
-    homepage = "https://github.com/ebraminio/aiosseclient";
-    changelog = "https://github.com/ebraminio/aiosseclient/releases/tag/${version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 755147a1865e..d3194c6a8067 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -427,8 +427,6 @@ self: super: with self; {
 
   aiosql = callPackage ../development/python-modules/aiosql { };
 
-  aiosseclient = callPackage ../development/python-modules/aiosseclient { };
-
   aiosenz = callPackage ../development/python-modules/aiosenz { };
 
   aioserial = callPackage ../development/python-modules/aioserial { };
