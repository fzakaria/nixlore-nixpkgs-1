From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jellyfin-ffmpeg: 6.0.1-8 -> 7.0.2-5
Date: Mon, 28 Oct 2024 19:47:31 +0000
Message-ID: <351966.patch.c6985d118667@nixpkgs.nixlore.dev>
In-Reply-To: <351966@nixpkgs.nixlore.dev>
References: <351966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351966/commits/c6985d118667601c2324dd85e11159f1eccf2bff
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jellyfin/jellyfin-ffmpeg/releases/tag/v7.0.2-1
https://github.com/jellyfin/jellyfin-ffmpeg/releases/tag/v7.0.2-2
https://github.com/jellyfin/jellyfin-ffmpeg/releases/tag/v7.0.2-2
https://github.com/jellyfin/jellyfin-ffmpeg/releases/tag/v7.0.2-4
https://github.com/jellyfin/jellyfin-ffmpeg/releases/tag/v7.0.2-5
---
 .../libraries/jellyfin-ffmpeg/default.nix       | 17 ++++-------------
 1 file changed, 4 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/libraries/jellyfin-ffmpeg/default.nix b/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
index dd469d3762c0..2e44580b0920 100644
--- a/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
+++ b/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
@@ -1,33 +1,24 @@
-{ ffmpeg_6-full
+{ ffmpeg_7-full
 , fetchFromGitHub
 , fetchpatch
 , lib
 }:
 
 let
-  version = "6.0.1-8";
+  version = "7.0.2-5";
 in
 
-(ffmpeg_6-full.override {
+(ffmpeg_7-full.override {
   inherit version; # Important! This sets the ABI.
   source = fetchFromGitHub {
     owner = "jellyfin";
     repo = "jellyfin-ffmpeg";
     rev = "v${version}";
-    hash = "sha256-29g3BUdNcFEGjHkc/1qxOGazIfg0DLDIwoiDCI/aEKc=";
+    hash = "sha256-cqyXQNx65eLEumOoSCucNpAqShMhiPqzsKc/GjKKQOA=";
   };
 }).overrideAttrs (old: {
   pname = "jellyfin-ffmpeg";
 
-  # Clobber upstream patches as they don't apply to the Jellyfin fork
-  patches = [
-    (fetchpatch {
-      name = "fix_build_failure_due_to_libjxl_version_to_new";
-      url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/75b1a555a70c178a9166629e43ec2f6250219eb2";
-      hash = "sha256-+2kzfPJf5piim+DqEgDuVEEX5HLwRsxq0dWONJ4ACrU=";
-    })
-  ];
-
   configureFlags = old.configureFlags ++ [
     "--extra-version=Jellyfin"
     "--disable-ptx-compression" # https://github.com/jellyfin/jellyfin/issues/7944#issuecomment-1156880067
