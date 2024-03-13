From: "Siddhartha" <dev@sdht.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freepats: 20060219 -> 20221026
Date: Wed, 13 Mar 2024 19:01:19 +0000
Message-ID: <295680.patch.ad609212ebb5@nixpkgs.nixlore.dev>
In-Reply-To: <295680@nixpkgs.nixlore.dev>
References: <295680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295680/commits/ad609212ebb59c61addde3c7e441531babf75044
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/freepats/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/data/misc/freepats/default.nix b/pkgs/data/misc/freepats/default.nix
index bb8dae0cf6a5..a14f166049db 100644
--- a/pkgs/data/misc/freepats/default.nix
+++ b/pkgs/data/misc/freepats/default.nix
@@ -1,14 +1,16 @@
-{ lib, stdenv, fetchurl }:
+{ lib, stdenv, fetchurl, p7zip }:
 
 stdenv.mkDerivation rec {
   pname = "freepats";
-  version = "20060219";
+  version = "20221026";
 
   src = fetchurl {
-    url = "https://freepats.zenvoid.org/freepats-${version}.tar.bz2";
-    sha256 = "12iw36rd94zirll96cd5k0va7p5hxmf2shvjlhzihcmjaw8flq82";
+    url = "https://freepats.zenvoid.org/SoundSets/FreePats-GeneralMIDI/FreePatsGM-SF2-${version}.7z";
+    hash = "sha256-wvXHd4UeOthsuhGb+RqmuRUCJRLoHDfqAQ7mo/i1QV0=";
   };
 
+  nativeBuildInputs = [ p7zip ];
+
   installPhase = ''mkdir "$out"; cp -r . "$out"'';
 
   meta = with lib; {
