From: "merrkry" <merrkry@tsubasa.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tsukimi: add nix-update-script to passthru
Date: Thu, 31 Oct 2024 11:53:23 +0000
Message-ID: <352587.patch.d0bc84049dda@nixpkgs.nixlore.dev>
In-Reply-To: <352587@nixpkgs.nixlore.dev>
References: <352587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352587/commits/d0bc84049ddacf1b0922023abc0e653d9aec29c2
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tsukimi/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ts/tsukimi/package.nix b/pkgs/by-name/ts/tsukimi/package.nix
index d1db64f7e9bc..a78d940f85ae 100644
--- a/pkgs/by-name/ts/tsukimi/package.nix
+++ b/pkgs/by-name/ts/tsukimi/package.nix
@@ -12,6 +12,7 @@
   wrapGAppsHook4,
   makeDesktopItem,
   stdenv,
+  nix-update-script,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "tsukimi";
@@ -68,6 +69,8 @@ rustPlatform.buildRustPackage rec {
     install -Dm644 resources/moe.tsuna.tsukimi.desktop.in $out/share/applications/moe.tsuna.tsukimi.desktop
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Simple third-party Emby client, featured with GTK4-RS, MPV and GStreamer";
     homepage = "https://github.com/tsukinaha/tsukimi";
