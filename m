From: "Davis Schirmer" <git@djds.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add cosmetic fixes to unifi-controller
Date: Mon, 18 Nov 2024 15:29:36 +0000
Message-ID: <356993.patch.d1842a77358a@nixpkgs.nixlore.dev>
In-Reply-To: <356993@nixpkgs.nixlore.dev>
References: <356993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356993/commits/d1842a77358ad23f998fe33a83e4d955e55e5203
X-GitHub-Login: djds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unifi/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unifi/package.nix b/pkgs/by-name/un/unifi/package.nix
index 14ff55384314..f252a2d5cf3e 100644
--- a/pkgs/by-name/un/unifi/package.nix
+++ b/pkgs/by-name/un/unifi/package.nix
@@ -13,14 +13,16 @@ stdenv.mkDerivation rec {
   # see https://community.ui.com/releases / https://www.ui.com/download/unifi
   src = fetchurl {
     url = "https://dl.ui.com/unifi/${version}/unifi_sysvinit_all.deb";
-    sha256 = "sha256-004ZJEoj23FyFEBznqrpPzQ9E6DYpD7gBxa3ewSunIo=";
+    hash = "sha256-004ZJEoj23FyFEBznqrpPzQ9E6DYpD7gBxa3ewSunIo=";
   };
 
   nativeBuildInputs = [ dpkg ];
 
   unpackPhase = ''
     runHook preUnpack
+
     dpkg-deb -x $src ./
+
     runHook postUnpack
   '';
 
@@ -48,6 +50,5 @@ stdenv.mkDerivation rec {
       globin
       patryk27
     ];
-    knownVulnerabilities = [ ];
   };
 }
