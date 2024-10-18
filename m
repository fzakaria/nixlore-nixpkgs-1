From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.llama-cpp-python: add passthru.test to build with CUDA support
Date: Fri, 18 Oct 2024 23:29:53 +0000
Message-ID: <349657.patch.cc1ac71df550@nixpkgs.nixlore.dev>
In-Reply-To: <349657@nixpkgs.nixlore.dev>
References: <349657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349657/commits/cc1ac71df5506424d9a6f27969515bc930e08d74
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llama-cpp-python/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/llama-cpp-python/default.nix b/pkgs/development/python-modules/llama-cpp-python/default.nix
index 9a2f9458a875..30eaf7ee6b77 100644
--- a/pkgs/development/python-modules/llama-cpp-python/default.nix
+++ b/pkgs/development/python-modules/llama-cpp-python/default.nix
@@ -10,6 +10,7 @@
   pytestCheckHook,
   pythonOlder,
   scikit-build-core,
+  llama-cpp-python,
 
   config,
   cudaSupport ? config.cudaSupport,
@@ -86,6 +87,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "llama_cpp" ];
 
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+  passthru.tests.llama-cpp-python = llama-cpp-python.override { cudaSupport = true; };
 
   meta = {
     description = "Python bindings for llama.cpp";
