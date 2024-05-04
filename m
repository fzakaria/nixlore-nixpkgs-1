From: "Danielle" <dani@builds.terrible.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "tailscale: apply basic systemd hardening (#306241)"
Date: Sat, 04 May 2024 21:33:18 +0000
Message-ID: <309119.patch.1cc23f964dc0@nixpkgs.nixlore.dev>
In-Reply-To: <309119@nixpkgs.nixlore.dev>
References: <309119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309119/commits/1cc23f964dc07733034c1646d440a2d9ebb41ae5
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit b247c414c4a573dc4edeceb8b8426b5d6545dcfd.
---
 pkgs/servers/tailscale/default.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
index 40d832620c3f..20637c70129f 100644
--- a/pkgs/servers/tailscale/default.nix
+++ b/pkgs/servers/tailscale/default.nix
@@ -9,7 +9,6 @@
 , shadow
 , procps
 , nixosTests
-, fetchpatch
 }:
 
 let
@@ -27,15 +26,6 @@ buildGoModule {
   };
   vendorHash = "sha256-pYeHqYd2cCOVQlD1r2lh//KC+732H0lj1fPDBr+W8qA=";
 
-  patches = [
-    # Reverts "cmd/tailscaled/tailscaled.service: revert recent hardening"
-    (fetchpatch {
-      url = "https://github.com/tailscale/tailscale/commit/2889fabaefc50040507ead652d6d2b212f476c2b.patch";
-      hash = "sha256-DPBrv7kjSVXhmptUGGzOkaP4iXi/Bym3lvqy4otL9HE=";
-      revert = true;
-    })
-  ];
-
   nativeBuildInputs = lib.optionals stdenv.isLinux [ makeWrapper ];
 
   CGO_ENABLED = 0;
