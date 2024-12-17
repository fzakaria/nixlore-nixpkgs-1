From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ekho: use new Darwin SDK pattern
Date: Tue, 17 Dec 2024 13:24:16 +0000
Message-ID: <365902.patch.4f6ed7ed35a3@nixpkgs.nixlore.dev>
In-Reply-To: <365902@nixpkgs.nixlore.dev>
References: <365902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365902/commits/4f6ed7ed35a3a3c0afce54454e1a45fae764ac3c
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ek/ekho/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ek/ekho/package.nix b/pkgs/by-name/ek/ekho/package.nix
index a1b42a0e46e7..13f62d3fe065 100644
--- a/pkgs/by-name/ek/ekho/package.nix
+++ b/pkgs/by-name/ek/ekho/package.nix
@@ -11,7 +11,6 @@
   espeak-ng,
   sonic,
   utf8cpp,
-  darwin,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -47,9 +46,9 @@ stdenv.mkDerivation (finalAttrs: {
     espeak-ng
     sonic
     utf8cpp
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.apple_sdk.frameworks.AudioUnit ];
+  ];
 
-  meta = with lib; {
+  meta = {
     description = "Chinese text-to-speech software";
     homepage = "http://www.eguidedog.net/ekho.php";
     longDescription = ''
@@ -59,9 +58,9 @@ stdenv.mkDerivation (finalAttrs: {
       (a dialect in Taiwan), Tibetan, Ngangien (an ancient Chinese before
       Yuan Dynasty) and Korean (in trial).
     '';
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux ++ platforms.darwin;
-    maintainers = with maintainers; [ aaronjheng ];
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ aaronjheng ];
     mainProgram = "ekho";
   };
 })
