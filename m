From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nil: don't depend on latest nix version
Date: Tue, 11 Mar 2025 12:25:10 +0000
Message-ID: <388965.patch.a09345e0e7f9@nixpkgs.nixlore.dev>
In-Reply-To: <388965@nixpkgs.nixlore.dev>
References: <388965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388965/commits/a09345e0e7f9fbcaff91b54e8a5f1191c92eee24
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this was added when we didn't had nix 2.24 as the default.
I don't think this should be needed anymore?
---
 pkgs/by-name/ni/nil/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ni/nil/package.nix b/pkgs/by-name/ni/nil/package.nix
index 9d9a59704211..2a60b5c08343 100644
--- a/pkgs/by-name/ni/nil/package.nix
+++ b/pkgs/by-name/ni/nil/package.nix
@@ -2,7 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
-  nixVersions,
+  nix,
   nix-update-script,
 }:
 
@@ -20,9 +20,7 @@ rustPlatform.buildRustPackage rec {
   useFetchCargoVendor = true;
   cargoHash = "sha256-7TR/xTc66WpPszJDrpisVvHXl2+FGrUOskZAkGyY04Q=";
 
-  nativeBuildInputs = [
-    (lib.getBin nixVersions.latest)
-  ];
+  nativeBuildInputs = [ nix ];
 
   env.CFG_RELEASE = version;
 
