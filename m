From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gromit-mpx: add update script
Date: Sun, 05 Jan 2025 09:01:11 +0000
Message-ID: <371087.patch.253a102b13a5@nixpkgs.nixlore.dev>
In-Reply-To: <371087@nixpkgs.nixlore.dev>
References: <371087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371087/commits/253a102b13a5961a1e077e7e372573c36091ef3a
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gromit-mpx/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gr/gromit-mpx/package.nix b/pkgs/by-name/gr/gromit-mpx/package.nix
index 93e5cbfc5f91..8058d7e92880 100644
--- a/pkgs/by-name/gr/gromit-mpx/package.nix
+++ b/pkgs/by-name/gr/gromit-mpx/package.nix
@@ -17,6 +17,7 @@
   libdbusmenu,
   lz4,
   wrapGAppsHook3,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -51,6 +52,8 @@ stdenv.mkDerivation (finalAttrs: {
     lz4
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Desktop annotation tool";
     longDescription = ''
