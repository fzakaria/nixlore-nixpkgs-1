From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] neatvnc: 0.8.1 -> 0.9.0
Date: Mon, 03 Mar 2025 09:18:28 +0000
Message-ID: <386652.patch.a678d45f1daf@nixpkgs.nixlore.dev>
In-Reply-To: <386652@nixpkgs.nixlore.dev>
References: <386652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386652/commits/a678d45f1daf638dd5811e6ad7bc2d839c4e8032
X-GitHub-Login: bluesheeptoken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/any1/neatvnc/compare/v0.8.1...v0.9.0

Changelog: https://github.com/any1/neatvnc/releases/tag/v0.9.0
(cherry picked from commit b4127a9f952b3f068037da7fb903f82fcf01a5cf)
---
 pkgs/by-name/ne/neatvnc/fix-ffmpeg.patch | 13 -------------
 pkgs/by-name/ne/neatvnc/package.nix      | 11 ++---------
 2 files changed, 2 insertions(+), 22 deletions(-)
 delete mode 100644 pkgs/by-name/ne/neatvnc/fix-ffmpeg.patch

diff --git a/pkgs/by-name/ne/neatvnc/fix-ffmpeg.patch b/pkgs/by-name/ne/neatvnc/fix-ffmpeg.patch
deleted file mode 100644
index f4839945d104..000000000000
--- a/pkgs/by-name/ne/neatvnc/fix-ffmpeg.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/h264-encoder.c b/src/h264-encoder.c
-index 6ad0262..f4a4421 100644
---- a/src/h264-encoder.c
-+++ b/src/h264-encoder.c
-@@ -547,7 +547,7 @@ struct h264_encoder* h264_encoder_create(uint32_t width, uint32_t height,
- 		goto codec_context_failure;
- 
- 	self->codec_ctx->hw_frames_ctx =
--		av_buffer_ref(self->filter_out->inputs[0]->hw_frames_ctx);
-+		av_buffer_ref(av_buffersink_get_hw_frames_ctx(self->filter_out));
- 
- 	AVDictionary *opts = NULL;
- 	av_dict_set_int(&opts, "async_depth", 1, 0);
diff --git a/pkgs/by-name/ne/neatvnc/package.nix b/pkgs/by-name/ne/neatvnc/package.nix
index 29f2186ec54c..d6361474fb66 100644
--- a/pkgs/by-name/ne/neatvnc/package.nix
+++ b/pkgs/by-name/ne/neatvnc/package.nix
@@ -15,22 +15,15 @@
 
 stdenv.mkDerivation rec {
   pname = "neatvnc";
-  version = "0.8.1";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "any1";
     repo = "neatvnc";
     rev = "v${version}";
-    hash = "sha256-2gPDcFcu1kGIDubguL38Z0K+k7WGFf7DX8yZteedcNg=";
+    hash = "sha256-O4o225zufEpd+uu5IVGn7Iq+DyUUqd4obAw2h7tEpkI=";
   };
 
-  patches = [
-    # Fix build with latest ffmpeg
-    # Backport of https://github.com/any1/neatvnc/commit/7e008743bf872598b4fcdb2a821041064ce5dd01
-    # FIXME: remove in next update
-    ./fix-ffmpeg.patch
-  ];
-
   strictDeps = true;
 
   nativeBuildInputs = [
