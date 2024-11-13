From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aegisub: if openal is disabled && on darwin, exclude from compile
Date: Wed, 13 Nov 2024 20:35:47 +0000
Message-ID: <355749.patch.75b704c572fe@nixpkgs.nixlore.dev>
In-Reply-To: <355749@nixpkgs.nixlore.dev>
References: <355749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355749/commits/75b704c572feef4e643cc3c324c3e8d3389c65eb
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aegisub/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ae/aegisub/package.nix b/pkgs/by-name/ae/aegisub/package.nix
index 0c55f91871d2..530e6ac00189 100644
--- a/pkgs/by-name/ae/aegisub/package.nix
+++ b/pkgs/by-name/ae/aegisub/package.nix
@@ -4,7 +4,6 @@
   boost,
   cmake,
   config,
-  darwin,
   expat,
   fetchFromGitHub,
   fetchpatch,
@@ -91,9 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ]
   ++ lib.optionals alsaSupport [ alsa-lib ]
-  ++ lib.optionals openalSupport [
-    (if stdenv.hostPlatform.isDarwin then OpenAL else openal)
-  ]
+  ++ lib.optionals (openalSupport && !stdenv.hostPlatform.isDarwin) [ openal ]
   ++ lib.optionals portaudioSupport [ portaudio ]
   ++ lib.optionals pulseaudioSupport [ libpulseaudio ]
   ++ lib.optionals spellcheckSupport [ hunspell ];
@@ -130,6 +127,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeBuildDir = "build-directory";
 
+  cmakeFlags = lib.optionals (stdenv.hostPlatform.isDarwin && !openalSupport) [
+    # OpenAL is in the SDK and linked unless we disable it
+    "-DWITH_OPENAL=OFF"
+  ];
+
   strictDeps = true;
 
   meta = {
