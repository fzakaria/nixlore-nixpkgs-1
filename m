From: "Peter Kling" <1018801+pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] speechd: 0.11.5 -> 0.12.0-rc4
Date: Wed, 15 Jan 2025 06:11:54 +0000
Message-ID: <373940.patch.defa4cb9eafa@nixpkgs.nixlore.dev>
In-Reply-To: <373940@nixpkgs.nixlore.dev>
References: <373940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373940/commits/defa4cb9eafa7a5b1ef81283b98f67b0f38f1c65
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upgrade to `0.12.0-rc4` enables building `speechd-minimal` on Darwin.
---
 pkgs/by-name/sp/speechd/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sp/speechd/package.nix b/pkgs/by-name/sp/speechd/package.nix
index 58bee929bfab..443ae960ca0d 100644
--- a/pkgs/by-name/sp/speechd/package.nix
+++ b/pkgs/by-name/sp/speechd/package.nix
@@ -38,11 +38,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "speech-dispatcher";
-  version = "0.11.5";
+  version = "0.12.0-rc4";
 
   src = fetchurl {
     url = "https://github.com/brailcom/speechd/releases/download/${version}/${pname}-${version}.tar.gz";
-    sha256 = "sha256-HOR1n/q7rxrrQzpewHOb4Gdum9+66URKezvhsq8+wSs=";
+    sha256 = "sha256-OXie09kZhad2Wno+gucMm6Rfkix8Y+aTQqHc+pIlQm0=";
   };
 
   patches =
@@ -77,9 +77,11 @@ stdenv.mkDerivation rec {
       libsndfile
       libao
       libpulseaudio
-      alsa-lib
       python
     ]
+    ++ lib.optionals withAlsa [
+      alsa-lib
+    ]
     ++ lib.optionals withEspeak [
       espeak
       sonic
@@ -146,7 +148,7 @@ stdenv.mkDerivation rec {
       berce
       jtojnar
     ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     mainProgram = "speech-dispatcher";
   };
 }
