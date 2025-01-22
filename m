From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] kdePackages.angelfish: fetchCargoTarball -> fetchCargoVendor
Date: Wed, 22 Jan 2025 21:29:05 +0000
Message-ID: <375938.patch.afc86c878cfe@nixpkgs.nixlore.dev>
In-Reply-To: <375938@nixpkgs.nixlore.dev>
References: <375938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375938/commits/afc86c878cfecb8e570b2f23b57fa7bddac4a5b2
X-GitHub-Login: nadiaholmquist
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
