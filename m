From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.llama-cpp-python: use stdenv from cudaPackages
Date: Fri, 18 Oct 2024 23:29:54 +0000
Message-ID: <349657.patch.f4e43ac27394@nixpkgs.nixlore.dev>
In-Reply-To: <349657@nixpkgs.nixlore.dev>
References: <349657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349657/commits/f4e43ac273943bedb957d13fcdcf0cba4203e9bc
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llama-cpp-python/default.nix       | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/llama-cpp-python/default.nix b/pkgs/development/python-modules/llama-cpp-python/default.nix
index 30eaf7ee6b77..4c0391858e4a 100644
--- a/pkgs/development/python-modules/llama-cpp-python/default.nix
+++ b/pkgs/development/python-modules/llama-cpp-python/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   cmake,
   fetchFromGitHub,
@@ -23,14 +24,18 @@
   scipy,
   huggingface-hub,
 }:
-
-buildPythonPackage rec {
-  pname = "llama-cpp-python";
+let
   version = "0.3.1";
+in
+buildPythonPackage {
+  pname = "llama-cpp-python";
+  inherit version;
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
+  stdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv;
+
   src = fetchFromGitHub {
     owner = "abetlen";
     repo = "llama-cpp-python";
