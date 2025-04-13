From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] uefisettings: add updateScript
Date: Sun, 13 Apr 2025 13:52:36 +0000
Message-ID: <398371.patch.389c75dd115d@nixpkgs.nixlore.dev>
In-Reply-To: <398371@nixpkgs.nixlore.dev>
References: <398371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398371/commits/389c75dd115df15d0ae65de433c49e07f564d86b
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ue/uefisettings/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ue/uefisettings/package.nix b/pkgs/by-name/ue/uefisettings/package.nix
index 3177263e2471..ef6c96c90a46 100644
--- a/pkgs/by-name/ue/uefisettings/package.nix
+++ b/pkgs/by-name/ue/uefisettings/package.nix
@@ -2,6 +2,7 @@
   fetchFromGitHub,
   lib,
   rustPlatform,
+  unstableGitUpdater,
 }:
 
 rustPlatform.buildRustPackage {
@@ -15,6 +16,8 @@ rustPlatform.buildRustPackage {
     hash = "sha256-Cik8uVdzhMmgXfx23axkUJBg8zd5afMgYvluN0BJsdo=";
   };
 
+  passthru.updateScript = unstableGitUpdater { };
+
   useFetchCargoVendor = true;
   cargoHash = "sha256-adCC5o17j6tuffymiLUn2SEPlrjMzYn6a74/4a9HI/w=";
 
