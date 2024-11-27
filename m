From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] compressed-tensors: init at 0.8.0
Date: Wed, 27 Nov 2024 16:10:59 +0000
Message-ID: <359609.patch.6c0665582883@nixpkgs.nixlore.dev>
In-Reply-To: <359609@nixpkgs.nixlore.dev>
References: <359609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359609/commits/6c06655828838b2624b05da2716a238a54efe43f
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a dependency of vllm-0.6.4.
---
 .../compressed-tensors/default.nix            | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/compressed-tensors/default.nix

diff --git a/pkgs/development/python-modules/compressed-tensors/default.nix b/pkgs/development/python-modules/compressed-tensors/default.nix
new file mode 100644
index 000000000000..c20856a1909a
--- /dev/null
+++ b/pkgs/development/python-modules/compressed-tensors/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pydantic,
+  transformers,
+  torch,
+}:
+
+buildPythonPackage rec {
+  pname = "compressed-tensors";
+  version = "0.8.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "neuralmagic";
+    repo = pname;
+    rev = "refs/tags/${version}";
+    hash = "sha256-iTCGfufnrCT1LMz0e5MfD4XfbvYhUb/Ujbfnb5MkTUw=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    pydantic
+    transformers
+    torch
+  ];
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8c0fe5e270bd..9f0ea4866ae2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2524,6 +2524,8 @@ self: super: with self; {
 
   compressai = callPackage ../development/python-modules/compressai { };
 
+  compressed-tensors = callPackage ../development/python-modules/compressed-tensors { };
+
   compressed-rtf = callPackage ../development/python-modules/compressed-rtf { };
 
   concurrent-log-handler = callPackage ../development/python-modules/concurrent-log-handler { };
