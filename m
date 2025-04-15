From: "NullCube" <nullcub3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ckan: add passthru.updateScript
Date: Tue, 15 Apr 2025 09:48:19 +0000
Message-ID: <398819.patch.df05ca5c2a59@nixpkgs.nixlore.dev>
In-Reply-To: <398819@nixpkgs.nixlore.dev>
References: <398819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398819/commits/df05ca5c2a59b714d8322b3fb2bf20ff60fc9c4e
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ck/ckan/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ck/ckan/package.nix b/pkgs/by-name/ck/ckan/package.nix
index 14fce13de723..c0fd0e588c6f 100644
--- a/pkgs/by-name/ck/ckan/package.nix
+++ b/pkgs/by-name/ck/ckan/package.nix
@@ -9,6 +9,7 @@
   imagemagick,
   copyDesktopItems,
   makeDesktopItem,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -75,6 +76,8 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Mod manager for Kerbal Space Program";
     mainProgram = "ckan";
