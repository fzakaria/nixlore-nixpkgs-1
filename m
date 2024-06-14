From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] python3Packages.openai-triton: use torch's version of cudaPackages
Date: Fri, 14 Jun 2024 03:48:10 +0000
Message-ID: <319711.patch.25f4a4849a9d@nixpkgs.nixlore.dev>
In-Reply-To: <319711@nixpkgs.nixlore.dev>
References: <319711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319711/commits/25f4a4849a9da47d345c4d5c2298ea7a00ee392f
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f7e0ce860748..0b2a068920f9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9237,7 +9237,7 @@ self: super: with self; {
 
   openai-triton = callPackage ../development/python-modules/openai-triton {
     llvm = pkgs.openai-triton-llvm;
-    cudaPackages = pkgs.cudaPackages_12_1;
+    inherit (torch.passthru) cudaPackages;
   };
 
   openai-triton-cuda = self.openai-triton.override {
