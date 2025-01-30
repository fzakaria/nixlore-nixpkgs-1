From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.angelfish: fetchCargoTarball -> fetchCargoVendor
Date: Thu, 30 Jan 2025 15:18:07 +0000
Message-ID: <378009.patch.e7e83282620a@nixpkgs.nixlore.dev>
In-Reply-To: <378009@nixpkgs.nixlore.dev>
References: <378009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378009/commits/e7e83282620ab9486d005ba3558b50ceb62c68b6
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I messed this one up before.

Fixes: 924f85ec5bb2 ("kdePackages.angelfish: fetchCargoTarball -> fetchCargoVendor")
---
 pkgs/kde/gear/angelfish/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/kde/gear/angelfish/default.nix b/pkgs/kde/gear/angelfish/default.nix
index 3d6a8ae1ae44..a5ba3104eb3e 100644
--- a/pkgs/kde/gear/angelfish/default.nix
+++ b/pkgs/kde/gear/angelfish/default.nix
@@ -13,11 +13,11 @@ mkKdeDerivation rec {
   pname = "angelfish";
   inherit (sources.${pname}) version;
 
-  cargoDeps = rustPlatform.fetchCargoTarball {
+  cargoDeps = rustPlatform.fetchCargoVendor {
     # include version in the name so we invalidate the FOD
     name = "${pname}-${version}";
     src = sources.${pname};
-    hash = "sha256-offD53HaPG0GQk+aPjRzhhc8d8wfHYmdaJ0X8NtluMU=";
+    hash = "sha256-5TMHytHLIjdzY6O1+V9do/JCfxFfBkYD+bd+FNLlrMk=";
   };
 
   extraNativeBuildInputs = [
