From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.aiosseclient: init at 0.1.3
Date: Sat, 01 Mar 2025 12:35:57 +0000
Message-ID: <386076.patch.cda51909e082@nixpkgs.nixlore.dev>
In-Reply-To: <386076@nixpkgs.nixlore.dev>
References: <386076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386076/commits/cda51909e082dc6d7ebb772febfbdbf7c3b57320
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Asynchronous Server Side Events (SSE) client

https://github.com/ebraminio/aiosseclient
---
 .../python-modules/aiosseclient/default.nix   | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiosseclient/default.nix

diff --git a/pkgs/development/python-modules/aiosseclient/default.nix b/pkgs/development/python-modules/aiosseclient/default.nix
new file mode 100644
index 000000000000..eddfa0841b48
--- /dev/null
+++ b/pkgs/development/python-modules/aiosseclient/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  aiohttp,
+}:
+
+buildPythonPackage rec {
+  pname = "aiosseclient";
+  version = "0.1.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ebraminio";
+    repo = "aiosseclient";
+    rev = version;
+    hash = "sha256-T97HmO53w1zNpASPU+LRcnqtnQVqPWtlOXycpBw4WmY=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ aiohttp ];
+
+  # Test requires network access
+  doCheck = false;
+
+  pythonImportsCheck = [ "aiosseclient" ];
+
+  meta = {
+    description = "Asynchronous Server Side Events (SSE) client";
+    homepage = "https://github.com/ebraminio/aiosseclient";
+    changelog = "https://github.com/ebraminio/aiosseclient/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fa6c77666d55..422c53a5ee3b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -427,6 +427,8 @@ self: super: with self; {
 
   aiosql = callPackage ../development/python-modules/aiosql { };
 
+  aiosseclient = callPackage ../development/python-modules/aiosseclient { };
+
   aiosenz = callPackage ../development/python-modules/aiosenz { };
 
   aioserial = callPackage ../development/python-modules/aioserial { };
