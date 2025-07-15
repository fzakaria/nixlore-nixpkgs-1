From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdrangel: 7.22.6 -> 7.22.8
Date: Tue, 15 Jul 2025 18:43:00 +0000
Message-ID: <425533.patch.7c53c38827ce@nixpkgs.nixlore.dev>
In-Reply-To: <425533@nixpkgs.nixlore.dev>
References: <425533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425533/commits/7c53c38827cea8608e8fab078a198d9842c64f98
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/sd/sdrangel/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/sd/sdrangel/package.nix b/pkgs/by-name/sd/sdrangel/package.nix
index 5e157e279093..95746b05086c 100644
--- a/pkgs/by-name/sd/sdrangel/package.nix
+++ b/pkgs/by-name/sd/sdrangel/package.nix
@@ -13,7 +13,6 @@
   dsdcc,
   faad2,
   fetchFromGitHub,
-  fetchpatch,
   fftwFloat,
   flac,
   glew,
@@ -44,13 +43,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sdrangel";
-  version = "7.22.6";
+  version = "7.22.8";
 
   src = fetchFromGitHub {
     owner = "f4exb";
     repo = "sdrangel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ymDKHGJNoCOMa1zzFvjTzFa34wP1+iKSfJZZi7Sk/GM=";
+    hash = "sha256-Uj6BzMUhhi/0Jz8jKe/MCiXinoKcyXy4DqC/USdkcpA=";
   };
 
   nativeBuildInputs = [
@@ -107,14 +106,6 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_12 ]
     ++ lib.optionals withSDRplay [ sdrplay ];
 
-  patches = [
-    # https://github.com/f4exb/sdrangel/pull/2439
-    (fetchpatch {
-      url = "https://github.com/f4exb/sdrangel/commit/60869b74f96b26e8a173f3f215c2badeaef9a136.patch";
-      hash = "sha256-Lq9pyissNmLYavLCISga0EWbRwisGnKiz6UYhzxJatc=";
-    })
-  ];
-
   cmakeFlags = [
     "-DAPT_DIR=${aptdec}"
     "-DDAB_DIR=${dab_lib}"
