From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chirpstack-fuota-server: fix update script
Date: Thu, 06 Feb 2025 21:47:43 +0000
Message-ID: <379922.patch.2096110ca661@nixpkgs.nixlore.dev>
In-Reply-To: <379922@nixpkgs.nixlore.dev>
References: <379922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379922/commits/2096110ca661be8ffd237d5c4f98293ba63c348e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chirpstack-fuota-server/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/chirpstack-fuota-server/package.nix b/pkgs/by-name/ch/chirpstack-fuota-server/package.nix
index d81d9ccb284e..8b7f88257f9b 100644
--- a/pkgs/by-name/ch/chirpstack-fuota-server/package.nix
+++ b/pkgs/by-name/ch/chirpstack-fuota-server/package.nix
@@ -3,7 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   versionCheckHook,
-  nix-update-script,
+  unstableGitUpdater,
 }:
 buildGoModule rec {
   pname = "chirpstack-fuota-server";
@@ -32,7 +32,9 @@ buildGoModule rec {
     "-skip=TestStorage" # Depends on external database server
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = unstableGitUpdater {
+    tagPrefix = "v";
+  };
 
   meta = {
     description = "FUOTA server which can be used together with ChirpStack Application Server";
