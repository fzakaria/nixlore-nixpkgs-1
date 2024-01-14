From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] distribution: add update script
Date: Sun, 14 Jan 2024 11:26:11 +0000
Message-ID: <280911.patch.58d8ba6d7f02@nixpkgs.nixlore.dev>
In-Reply-To: <280911@nixpkgs.nixlore.dev>
References: <280911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280911/commits/58d8ba6d7f02a83b03ee992cb2af95784543f5d1
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/distribution/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/di/distribution/package.nix b/pkgs/by-name/di/distribution/package.nix
index 9ade1080e3e2..9da917b51218 100644
--- a/pkgs/by-name/di/distribution/package.nix
+++ b/pkgs/by-name/di/distribution/package.nix
@@ -2,6 +2,7 @@
 , buildGoModule
 , fetchFromGitHub
 , fetchpatch
+, nix-update-script
 , testers
 , distribution
 }:
@@ -45,6 +46,7 @@ buildGoModule rec {
       package = distribution;
       version = "v${version}";
     };
+    updateScript = nix-update-script { };
   };
 
   meta = with lib; {
