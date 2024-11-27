From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] partial-json-parser: init at 0.2.1.1.post4
Date: Wed, 27 Nov 2024 16:11:01 +0000
Message-ID: <359609.patch.28fe3e52cdfd@nixpkgs.nixlore.dev>
In-Reply-To: <359609@nixpkgs.nixlore.dev>
References: <359609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359609/commits/28fe3e52cdfd8936fd9a455befb820f173353dfe
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a dependency of vllm-0.6.4.
---
 .../partial-json-parser/default.nix           | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/partial-json-parser/default.nix

diff --git a/pkgs/development/python-modules/partial-json-parser/default.nix b/pkgs/development/python-modules/partial-json-parser/default.nix
new file mode 100644
index 000000000000..7b03546ab9fc
--- /dev/null
+++ b/pkgs/development/python-modules/partial-json-parser/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pdm-backend,
+}:
+
+buildPythonPackage rec {
+  pname = "partial-json-parser";
+  version = "0.2.1.1.post4";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "partial_json_parser";
+    inherit version;
+    hash = "sha256-o48Rzriahvv70KytQXDUF9yzF2IcbsmrXytmUvP0YL8=";
+  };
+
+  build-system = [
+    pdm-backend
+  ];
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 10ef5569d20a..d51f218b62bc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9857,6 +9857,8 @@ self: super: with self; {
 
   parts = callPackage ../development/python-modules/parts { };
 
+  partial-json-parser = callPackage ../development/python-modules/partial-json-parser { };
+
   particle = callPackage ../development/python-modules/particle { };
 
   parver = callPackage ../development/python-modules/parver { };
