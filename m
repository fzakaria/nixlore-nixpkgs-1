From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] python3Packages.vllm: specify stdenv with bulidPython*.override
Date: Sun, 03 Dec 2023 23:25:14 +0000
Message-ID: <271947.patch.7b3a129bba7c@nixpkgs.nixlore.dev>
In-Reply-To: <271947@nixpkgs.nixlore.dev>
References: <271947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271947/commits/7b3a129bba7cd6d4490505a37f49dc65b3347628
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vllm/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 0d554e5a5491..ba1ab448f963 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -45,7 +45,7 @@
   rocmSupport ? !config.cudaSupport,
   rocmPackages ? { },
   gpuTargets ? [ ],
-}@args:
+}:
 
 let
   cutlass = fetchFromGitHub {
@@ -56,13 +56,14 @@ let
   };
 in
 
-buildPythonPackage rec {
+let
+  stdenv' = if cudaSupport then cudaPackages.backendStdenv else stdenv;
+in
+buildPythonPackage.override { stdenv = stdenv'; } rec {
   pname = "vllm";
   version = "0.6.2";
   pyproject = true;
 
-  stdenv = if cudaSupport then cudaPackages.backendStdenv else args.stdenv;
-
   src = fetchFromGitHub {
     owner = "vllm-project";
     repo = pname;
