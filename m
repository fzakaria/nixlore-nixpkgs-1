From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fmit: use finalAttrs
Date: Thu, 26 Jun 2025 18:35:27 +0000
Message-ID: <420308.patch.e43bb6058ab4@nixpkgs.nixlore.dev>
In-Reply-To: <420308@nixpkgs.nixlore.dev>
References: <420308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420308/commits/e43bb6058ab4e45cfd17f89df8b7fa111d1521b0
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/fmit/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/audio/fmit/default.nix b/pkgs/applications/audio/fmit/default.nix
index c2fab0492eee..57bcd948c15d 100644
--- a/pkgs/applications/audio/fmit/default.nix
+++ b/pkgs/applications/audio/fmit/default.nix
@@ -20,14 +20,14 @@ assert alsaSupport -> alsa-lib != null;
 assert jackSupport -> libjack2 != null;
 assert portaudioSupport -> portaudio != null;
 
-mkDerivation rec {
+mkDerivation (finalAttrs: {
   pname = "fmit";
   version = "1.2.14";
 
   src = fetchFromGitHub {
     owner = "gillesdegottex";
     repo = "fmit";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     sha256 = "1q062pfwz2vr9hbfn29fv54ip3jqfd9r99nhpr8w7mn1csy38azx";
   };
 
@@ -47,7 +47,7 @@ mkDerivation rec {
     ++ lib.optionals portaudioSupport [ portaudio ];
 
   postPatch = ''
-    substituteInPlace fmit.pro --replace '$$FMITVERSIONGITPRO' '${version}'
+    substituteInPlace fmit.pro --replace '$$FMITVERSIONGITPRO' '${finalAttrs.version}'
   '';
 
   qmakeFlags =
@@ -75,4 +75,4 @@ mkDerivation rec {
     maintainers = with lib.maintainers; [ orivej ];
     platforms = lib.platforms.linux;
   };
-}
+})
