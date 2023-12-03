From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] python3Packages.xformers: specify stdenv with bulidPython*.override
Date: Sun, 03 Dec 2023 23:25:15 +0000
Message-ID: <271947.patch.3f137b616b7e@nixpkgs.nixlore.dev>
In-Reply-To: <271947@nixpkgs.nixlore.dev>
References: <271947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271947/commits/3f137b616b7e1318a014679469bc5f1cb1211553
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xformers/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/xformers/default.nix b/pkgs/development/python-modules/xformers/default.nix
index 7b8e9a35f4d1..9e3f298d46c8 100644
--- a/pkgs/development/python-modules/xformers/default.nix
+++ b/pkgs/development/python-modules/xformers/default.nix
@@ -32,7 +32,9 @@ let
   inherit (torch) cudaCapabilities cudaPackages cudaSupport;
   version = "0.0.28.post3";
 in
-buildPythonPackage {
+buildPythonPackage.override {
+  stdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv;
+} {
   pname = "xformers";
   inherit version;
   pyproject = true;
@@ -64,8 +66,6 @@ buildPythonPackage {
     TORCH_CUDA_ARCH_LIST = "${lib.concatStringsSep ";" torch.cudaCapabilities}";
   };
 
-  stdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv;
-
   buildInputs = lib.optionals cudaSupport (
     with cudaPackages;
     [
