From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] linuxKernel.packages.linux_6_11.evdi: set broken for kernel >= 6.12
Date: Wed, 20 Nov 2024 18:48:52 +0000
Message-ID: <357624.patch.7e6a62051ed6@nixpkgs.nixlore.dev>
In-Reply-To: <357624@nixpkgs.nixlore.dev>
References: <357624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357624/commits/7e6a62051ed61a16904144f3593fe706bfad5999
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/evdi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/evdi/default.nix b/pkgs/os-specific/linux/evdi/default.nix
index e088246ff3de..e865b25ae9a3 100644
--- a/pkgs/os-specific/linux/evdi/default.nix
+++ b/pkgs/os-specific/linux/evdi/default.nix
@@ -59,8 +59,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  meta = with lib; {
-    broken = kernel.kernelOlder "4.19";
+  meta = {
+    broken = kernel.kernelOlder "4.19" || kernel.kernelAtLeast "6.12";
     changelog = "https://github.com/DisplayLink/evdi/releases/tag/v${finalAttrs.version}";
     description = "Extensible Virtual Display Interface";
     homepage = "https://www.displaylink.com/";
