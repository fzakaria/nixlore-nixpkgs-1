From: "Martin Madsen" <mj@factbird.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vorbis-tools: remove patch applied upstream
Date: Sun, 18 May 2025 11:57:32 +0000
Message-ID: <408355.patch.c529a88fcce2@nixpkgs.nixlore.dev>
In-Reply-To: <408355@nixpkgs.nixlore.dev>
References: <408355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408355/commits/c529a88fcce23f8114c9a28b16bee408e59fa0b0
X-GitHub-Login: martinjlowm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/vorbis-tools/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/applications/audio/vorbis-tools/default.nix b/pkgs/applications/audio/vorbis-tools/default.nix
index 8ff65cef581d..2632fafb6751 100644
--- a/pkgs/applications/audio/vorbis-tools/default.nix
+++ b/pkgs/applications/audio/vorbis-tools/default.nix
@@ -22,13 +22,6 @@ stdenv.mkDerivation rec {
     hash = "sha256-of493Gd3vc6/a3l+ft/gQ3lUskdW/8yMa4FrY+BGDd4=";
   };
 
-  # ld64 on darwin doesn't support nested archives and as the nested lib
-  # (libbase64.a) is not required to build so leave it out
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace share/Makefile.am \
-      --replace-fail libpicture_a_LIBADD '#libpicture_a_LIBADD'
-  '';
-
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
