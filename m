From: "Martin Madsen" <mj@factbird.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vorbis-tools: remove patch applied upstream
Date: Wed, 21 May 2025 16:02:45 +0000
Message-ID: <409468.patch.e1b8fcbb5af5@nixpkgs.nixlore.dev>
In-Reply-To: <409468@nixpkgs.nixlore.dev>
References: <409468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409468/commits/e1b8fcbb5af503b31cd6b4a1f484bd0206ac29c1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c529a88fcce23f8114c9a28b16bee408e59fa0b0)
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
