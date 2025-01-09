From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.livisi: init at 0.0.24
Date: Thu, 09 Jan 2025 11:48:44 +0000
Message-ID: <372347.patch.136f6a701f2f@nixpkgs.nixlore.dev>
In-Reply-To: <372347@nixpkgs.nixlore.dev>
References: <372347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372347/commits/136f6a701f2f7abaa3bb36a5b3736d0e76ecf889
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/livisi/default.nix         | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/livisi/default.nix

diff --git a/pkgs/development/python-modules/livisi/default.nix b/pkgs/development/python-modules/livisi/default.nix
new file mode 100644
index 000000000000..3075bdecebd8
--- /dev/null
+++ b/pkgs/development/python-modules/livisi/default.nix
@@ -0,0 +1,42 @@
+{
+  aiohttp,
+  buildPythonPackage,
+  colorlog,
+  fetchFromGitHub,
+  lib,
+  setuptools,
+  websockets,
+}:
+
+buildPythonPackage rec {
+  pname = "livisi";
+  version = "0.0.24";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "planbnet";
+    repo = "livisi";
+    tag = "v${version}";
+    hash = "sha256-ggEbzN9FfqT968hgOblIh5dfVibzgUEc4SoZfBGOCwo=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    colorlog
+    websockets
+  ];
+
+  pythonImportsCheck = [ "livisi" ];
+
+  # upstream has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Connection library for the abandoned Livisi Smart Home system";
+    homepage = "https://github.com/planbnet/livisi";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 429aa8ef9f85..8887171941a0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7540,6 +7540,8 @@ self: super: with self; {
 
   livereload = callPackage ../development/python-modules/livereload { };
 
+  livisi = callPackage ../development/python-modules/livisi { };
+
   lizard = callPackage ../development/python-modules/lizard { };
 
   llama-cpp-python = callPackage ../development/python-modules/llama-cpp-python { };
