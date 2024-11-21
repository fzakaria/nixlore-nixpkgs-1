From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] loudgain: move to by-name
Date: Thu, 21 Nov 2024 08:48:34 +0000
Message-ID: <357828.patch.fb61e646af00@nixpkgs.nixlore.dev>
In-Reply-To: <357828@nixpkgs.nixlore.dev>
References: <357828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357828/commits/fb61e646af0033d107b479e4952641fc1a7988b6
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/loudgain/fix-gcc-14.patch     |  23 ++++
 pkgs/by-name/lo/loudgain/package.nix          |  40 ++++++
 .../lo/loudgain/support-ffmpeg-5.patch        |  29 +++++
 .../lo/loudgain/support-ffmpeg-7.patch        | 123 ++++++++++++++++++
 pkgs/tools/audio/loudgain/default.nix         |  40 ------
 pkgs/tools/audio/loudgain/fix-gcc-14.patch    |  23 ----
 .../audio/loudgain/support-ffmpeg-5.patch     |  29 -----
 .../audio/loudgain/support-ffmpeg-7.patch     | 123 ------------------
 pkgs/top-level/all-packages.nix               |   2 -
 9 files changed, 215 insertions(+), 217 deletions(-)
 create mode 100644 pkgs/by-name/lo/loudgain/fix-gcc-14.patch
 create mode 100644 pkgs/by-name/lo/loudgain/package.nix
 create mode 100644 pkgs/by-name/lo/loudgain/support-ffmpeg-5.patch
 create mode 100644 pkgs/by-name/lo/loudgain/support-ffmpeg-7.patch
 delete mode 100644 pkgs/tools/audio/loudgain/default.nix
 delete mode 100644 pkgs/tools/audio/loudgain/fix-gcc-14.patch
 delete mode 100644 pkgs/tools/audio/loudgain/support-ffmpeg-5.patch
 delete mode 100644 pkgs/tools/audio/loudgain/support-ffmpeg-7.patch

diff --git a/pkgs/by-name/lo/loudgain/fix-gcc-14.patch b/pkgs/by-name/lo/loudgain/fix-gcc-14.patch
new file mode 100644
index 000000000000..eed9e6cc2638
--- /dev/null
+++ b/pkgs/by-name/lo/loudgain/fix-gcc-14.patch
@@ -0,0 +1,23 @@
+From ad9c7f8ddf0907d408b3d2fbf4d00ecb55af8d13 Mon Sep 17 00:00:00 2001
+From: Hugh McMaster <hugh.mcmaster@outlook.com>
+Date: Mon, 29 Jul 2024 23:13:16 +1000
+Subject: [PATCH] src/scan.c: Declare "AVCodec" to be "const AVCodec"
+
+This fixes compilation with GCC-14.
+---
+ src/scan.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/scan.c b/src/scan.c
+index 85b36b3..e02ed86 100644
+--- a/src/scan.c
++++ b/src/scan.c
+@@ -115,7 +115,7 @@ int scan_file(const char *file, unsigned index) {
+ 
+ 	AVFormatContext *container = NULL;
+ 
+-	AVCodec *codec;
++	const AVCodec *codec;
+ 	AVCodecContext *ctx;
+ 
+ 	AVFrame *frame;
diff --git a/pkgs/by-name/lo/loudgain/package.nix b/pkgs/by-name/lo/loudgain/package.nix
new file mode 100644
index 000000000000..2794ba52e89e
--- /dev/null
+++ b/pkgs/by-name/lo/loudgain/package.nix
@@ -0,0 +1,40 @@
+{ lib, stdenv, fetchFromGitHub, cmake, pkg-config, ffmpeg, libebur128
+, libresample, taglib, zlib }:
+
+stdenv.mkDerivation rec {
+  pname = "loudgain";
+  version = "0.6.8";
+
+  src = fetchFromGitHub {
+    owner = "Moonbase59";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-XLj+n0GlY/GAkJlW2JVMd0jxMzgdv/YeSTuF6QUIGwU=";
+  };
+
+  patches = [
+    # src/scan.c: Only call av_register_all() if using libavformat < 58.9.100
+    # https://github.com/Moonbase59/loudgain/pull/50
+    ./support-ffmpeg-5.patch
+
+    # src/scan.c: Declare "AVCodec" to be "const AVCodec"
+    # https://github.com/Moonbase59/loudgain/pull/65
+    ./fix-gcc-14.patch
+
+    # src/scan.c: Update for FFmpeg 7.0
+    # https://github.com/Moonbase59/loudgain/pull/66
+    ./support-ffmpeg-7.patch
+  ];
+
+  nativeBuildInputs = [ cmake pkg-config ];
+  buildInputs = [ ffmpeg libebur128 libresample taglib zlib ];
+
+  postInstall = ''
+    sed -e "1aPATH=$out/bin:\$PATH" -i "$out/bin/rgbpm"
+  '';
+
+  meta = src.meta // {
+    license = lib.licenses.free;
+    maintainers = with lib.maintainers; [ ehmry ];
+  };
+}
diff --git a/pkgs/by-name/lo/loudgain/support-ffmpeg-5.patch b/pkgs/by-name/lo/loudgain/support-ffmpeg-5.patch
new file mode 100644
index 000000000000..a35d259e0e7b
--- /dev/null
+++ b/pkgs/by-name/lo/loudgain/support-ffmpeg-5.patch
@@ -0,0 +1,29 @@
+From 977332e9e45477b1b41a5af7a2484f92b340413b Mon Sep 17 00:00:00 2001
+From: Hugh McMaster <hugh.mcmaster@outlook.com>
+Date: Thu, 1 Sep 2022 14:44:17 +1000
+Subject: [PATCH] src/scan.c: Only call av_register_all() if using libavformat
+ < 58.9.100
+
+This function is deprecated.
+
+Thanks to Leigh Scott for suggesting this patch.
+---
+ src/scan.c | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/src/scan.c b/src/scan.c
+index 85b36b3..ee72cf8 100644
+--- a/src/scan.c
++++ b/src/scan.c
+@@ -69,9 +69,9 @@ int scan_init(unsigned nb_files) {
+ 	 * It is now useless
+ 	 * https://github.com/FFmpeg/FFmpeg/blob/70d25268c21cbee5f08304da95be1f647c630c15/doc/APIchanges#L86
+ 	 */
+-  if (avformat_version() < AV_VERSION_INT(58,9,100))
++#if LIBAVFORMAT_VERSION_INT < AV_VERSION_INT(58,9,100)
+     av_register_all();
+-
++#endif
+ 	av_log_set_callback(scan_av_log);
+ 
+ 	scan_nb_files = nb_files;
diff --git a/pkgs/by-name/lo/loudgain/support-ffmpeg-7.patch b/pkgs/by-name/lo/loudgain/support-ffmpeg-7.patch
new file mode 100644
index 000000000000..25b70e8ef48b
--- /dev/null
+++ b/pkgs/by-name/lo/loudgain/support-ffmpeg-7.patch
@@ -0,0 +1,123 @@
+From 50741b98fb4b932759f05e8d208d80d93bcc8261 Mon Sep 17 00:00:00 2001
+From: Hugh McMaster <hugh.mcmaster@outlook.com>
+Date: Mon, 29 Jul 2024 23:15:35 +1000
+Subject: [PATCH] src/scan.c: Update for FFmpeg 7.0
+
+---
+ src/scan.c | 40 +++++++++++++++++++++-------------------
+ 1 file changed, 21 insertions(+), 19 deletions(-)
+
+diff --git a/src/scan.c b/src/scan.c
+index 85b36b3..91eb261 100644
+--- a/src/scan.c
++++ b/src/scan.c
+@@ -119,7 +119,7 @@ int scan_file(const char *file, unsigned index) {
+ 	AVCodecContext *ctx;
+ 
+ 	AVFrame *frame;
+-	AVPacket packet;
++	AVPacket *packet;
+ 
+ 	SwrContext *swr;
+ 
+@@ -177,8 +177,8 @@ int scan_file(const char *file, unsigned index) {
+ 	}
+ 
+   // try to get default channel layout (they aren’t specified in .wav files)
+-  if (!ctx->channel_layout)
+-    ctx->channel_layout = av_get_default_channel_layout(ctx->channels);
++  if (ctx->ch_layout.order == AV_CHANNEL_ORDER_UNSPEC)
++    av_channel_layout_default(&ctx->ch_layout, ctx->ch_layout.nb_channels);
+ 
+   // show some information about the file
+   // only show bits/sample where it makes sense
+@@ -187,21 +187,21 @@ int scan_file(const char *file, unsigned index) {
+     snprintf(infotext, sizeof(infotext), "%d bit, ",
+       ctx->bits_per_raw_sample > 0 ? ctx->bits_per_raw_sample : ctx->bits_per_coded_sample);
+   }
+-  av_get_channel_layout_string(infobuf, sizeof(infobuf), -1, ctx->channel_layout);
++  av_channel_layout_describe(&ctx->ch_layout, infobuf, sizeof(infobuf));
+   ok_printf("Stream #%d: %s, %s%d Hz, %d ch, %s",
+-    stream_id, codec->long_name, infotext, ctx->sample_rate, ctx->channels, infobuf);
++    stream_id, codec->long_name, infotext, ctx->sample_rate, ctx->ch_layout.nb_channels, infobuf);
+ 
+ 	scan_codecs[index] = codec -> id;
+ 
+-	av_init_packet(&packet);
++	packet = av_packet_alloc();
+ 
+-	packet.data = buffer;
+-	packet.size = buffer_size;
++	packet->data = buffer;
++	packet->size = buffer_size;
+ 
+ 	swr = swr_alloc();
+ 
+ 	*ebur128 = ebur128_init(
+-		ctx -> channels, ctx -> sample_rate,
++		ctx->ch_layout.nb_channels, ctx->sample_rate,
+ 		EBUR128_MODE_S | EBUR128_MODE_I | EBUR128_MODE_LRA |
+ 		EBUR128_MODE_SAMPLE_PEAK | EBUR128_MODE_TRUE_PEAK
+ 	);
+@@ -222,10 +222,10 @@ int scan_file(const char *file, unsigned index) {
+ 
+ 	progress_bar(0, 0, 0, 0);
+ 
+-	while (av_read_frame(container, &packet) >= 0) {
+-		if (packet.stream_index == stream_id) {
++	while (av_read_frame(container, packet) >= 0) {
++		if (packet->stream_index == stream_id) {
+ 
+-      rc = avcodec_send_packet(ctx, &packet);
++      rc = avcodec_send_packet(ctx, packet);
+       if (rc < 0) {
+         err_printf("Error while sending a packet to the decoder");
+         break;
+@@ -252,7 +252,7 @@ int scan_file(const char *file, unsigned index) {
+       av_frame_unref(frame);
+     }
+ 
+-		av_packet_unref(&packet);
++		av_packet_unref(packet);
+ 	}
+ 
+   // complete progress bar for very short files (only cosmetic)
+@@ -263,9 +263,11 @@ int scan_file(const char *file, unsigned index) {
+ 
+ 	av_frame_free(&frame);
+ 
++        av_packet_free(&packet);
++
+ 	swr_free(&swr);
+ 
+-	avcodec_close(ctx);
++	avcodec_free_context(&ctx);
+ 
+ 	avformat_close_input(&container);
+ 
+@@ -413,12 +415,12 @@ static void scan_frame(ebur128_state *ebur128, AVFrame *frame,
+ 	int                 out_linesize;
+ 	enum AVSampleFormat out_fmt = AV_SAMPLE_FMT_S16;
+ 
+-	av_opt_set_channel_layout(swr, "in_channel_layout", frame -> channel_layout, 0);
+-	av_opt_set_channel_layout(swr, "out_channel_layout", frame -> channel_layout, 0);
++	av_opt_set_chlayout(swr, "in_chlayout", &frame->ch_layout, 0);
++	av_opt_set_chlayout(swr, "out_chlayout", &frame->ch_layout, 0);
+ 
+   // add channel count to properly handle .wav reading
+-  av_opt_set_int(swr, "in_channel_count",  frame -> channels, 0);
+-  av_opt_set_int(swr, "out_channel_count", frame -> channels, 0);
++  av_opt_set_int(swr, "in_channel_count",  frame->ch_layout.nb_channels, 0);
++  av_opt_set_int(swr, "out_channel_count", frame->ch_layout.nb_channels, 0);
+ 
+   av_opt_set_int(swr, "in_sample_rate", frame -> sample_rate, 0);
+   av_opt_set_int(swr, "out_sample_rate", frame -> sample_rate, 0);
+@@ -434,7 +436,7 @@ static void scan_frame(ebur128_state *ebur128, AVFrame *frame,
+ 	}
+ 
+ 	out_size = av_samples_get_buffer_size(
+-		&out_linesize, frame -> channels, frame -> nb_samples, out_fmt, 0
++		&out_linesize, frame->ch_layout.nb_channels, frame->nb_samples, out_fmt, 0
+ 	);
+ 
+ 	out_data = av_malloc(out_size);
diff --git a/pkgs/tools/audio/loudgain/default.nix b/pkgs/tools/audio/loudgain/default.nix
deleted file mode 100644
index 2794ba52e89e..000000000000
--- a/pkgs/tools/audio/loudgain/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, cmake, pkg-config, ffmpeg, libebur128
-, libresample, taglib, zlib }:
-
-stdenv.mkDerivation rec {
-  pname = "loudgain";
-  version = "0.6.8";
-
-  src = fetchFromGitHub {
-    owner = "Moonbase59";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-XLj+n0GlY/GAkJlW2JVMd0jxMzgdv/YeSTuF6QUIGwU=";
-  };
-
-  patches = [
-    # src/scan.c: Only call av_register_all() if using libavformat < 58.9.100
-    # https://github.com/Moonbase59/loudgain/pull/50
-    ./support-ffmpeg-5.patch
-
-    # src/scan.c: Declare "AVCodec" to be "const AVCodec"
-    # https://github.com/Moonbase59/loudgain/pull/65
-    ./fix-gcc-14.patch
-
-    # src/scan.c: Update for FFmpeg 7.0
-    # https://github.com/Moonbase59/loudgain/pull/66
-    ./support-ffmpeg-7.patch
-  ];
-
-  nativeBuildInputs = [ cmake pkg-config ];
-  buildInputs = [ ffmpeg libebur128 libresample taglib zlib ];
-
-  postInstall = ''
-    sed -e "1aPATH=$out/bin:\$PATH" -i "$out/bin/rgbpm"
-  '';
-
-  meta = src.meta // {
-    license = lib.licenses.free;
-    maintainers = with lib.maintainers; [ ehmry ];
-  };
-}
diff --git a/pkgs/tools/audio/loudgain/fix-gcc-14.patch b/pkgs/tools/audio/loudgain/fix-gcc-14.patch
deleted file mode 100644
index eed9e6cc2638..000000000000
--- a/pkgs/tools/audio/loudgain/fix-gcc-14.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-From ad9c7f8ddf0907d408b3d2fbf4d00ecb55af8d13 Mon Sep 17 00:00:00 2001
-From: Hugh McMaster <hugh.mcmaster@outlook.com>
-Date: Mon, 29 Jul 2024 23:13:16 +1000
-Subject: [PATCH] src/scan.c: Declare "AVCodec" to be "const AVCodec"
-
-This fixes compilation with GCC-14.
----
- src/scan.c | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/src/scan.c b/src/scan.c
-index 85b36b3..e02ed86 100644
---- a/src/scan.c
-+++ b/src/scan.c
-@@ -115,7 +115,7 @@ int scan_file(const char *file, unsigned index) {
- 
- 	AVFormatContext *container = NULL;
- 
--	AVCodec *codec;
-+	const AVCodec *codec;
- 	AVCodecContext *ctx;
- 
- 	AVFrame *frame;
diff --git a/pkgs/tools/audio/loudgain/support-ffmpeg-5.patch b/pkgs/tools/audio/loudgain/support-ffmpeg-5.patch
deleted file mode 100644
index a35d259e0e7b..000000000000
--- a/pkgs/tools/audio/loudgain/support-ffmpeg-5.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-From 977332e9e45477b1b41a5af7a2484f92b340413b Mon Sep 17 00:00:00 2001
-From: Hugh McMaster <hugh.mcmaster@outlook.com>
-Date: Thu, 1 Sep 2022 14:44:17 +1000
-Subject: [PATCH] src/scan.c: Only call av_register_all() if using libavformat
- < 58.9.100
-
-This function is deprecated.
-
-Thanks to Leigh Scott for suggesting this patch.
----
- src/scan.c | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/src/scan.c b/src/scan.c
-index 85b36b3..ee72cf8 100644
---- a/src/scan.c
-+++ b/src/scan.c
-@@ -69,9 +69,9 @@ int scan_init(unsigned nb_files) {
- 	 * It is now useless
- 	 * https://github.com/FFmpeg/FFmpeg/blob/70d25268c21cbee5f08304da95be1f647c630c15/doc/APIchanges#L86
- 	 */
--  if (avformat_version() < AV_VERSION_INT(58,9,100))
-+#if LIBAVFORMAT_VERSION_INT < AV_VERSION_INT(58,9,100)
-     av_register_all();
--
-+#endif
- 	av_log_set_callback(scan_av_log);
- 
- 	scan_nb_files = nb_files;
diff --git a/pkgs/tools/audio/loudgain/support-ffmpeg-7.patch b/pkgs/tools/audio/loudgain/support-ffmpeg-7.patch
deleted file mode 100644
index 25b70e8ef48b..000000000000
--- a/pkgs/tools/audio/loudgain/support-ffmpeg-7.patch
+++ /dev/null
@@ -1,123 +0,0 @@
-From 50741b98fb4b932759f05e8d208d80d93bcc8261 Mon Sep 17 00:00:00 2001
-From: Hugh McMaster <hugh.mcmaster@outlook.com>
-Date: Mon, 29 Jul 2024 23:15:35 +1000
-Subject: [PATCH] src/scan.c: Update for FFmpeg 7.0
-
----
- src/scan.c | 40 +++++++++++++++++++++-------------------
- 1 file changed, 21 insertions(+), 19 deletions(-)
-
-diff --git a/src/scan.c b/src/scan.c
-index 85b36b3..91eb261 100644
---- a/src/scan.c
-+++ b/src/scan.c
-@@ -119,7 +119,7 @@ int scan_file(const char *file, unsigned index) {
- 	AVCodecContext *ctx;
- 
- 	AVFrame *frame;
--	AVPacket packet;
-+	AVPacket *packet;
- 
- 	SwrContext *swr;
- 
-@@ -177,8 +177,8 @@ int scan_file(const char *file, unsigned index) {
- 	}
- 
-   // try to get default channel layout (they aren’t specified in .wav files)
--  if (!ctx->channel_layout)
--    ctx->channel_layout = av_get_default_channel_layout(ctx->channels);
-+  if (ctx->ch_layout.order == AV_CHANNEL_ORDER_UNSPEC)
-+    av_channel_layout_default(&ctx->ch_layout, ctx->ch_layout.nb_channels);
- 
-   // show some information about the file
-   // only show bits/sample where it makes sense
-@@ -187,21 +187,21 @@ int scan_file(const char *file, unsigned index) {
-     snprintf(infotext, sizeof(infotext), "%d bit, ",
-       ctx->bits_per_raw_sample > 0 ? ctx->bits_per_raw_sample : ctx->bits_per_coded_sample);
-   }
--  av_get_channel_layout_string(infobuf, sizeof(infobuf), -1, ctx->channel_layout);
-+  av_channel_layout_describe(&ctx->ch_layout, infobuf, sizeof(infobuf));
-   ok_printf("Stream #%d: %s, %s%d Hz, %d ch, %s",
--    stream_id, codec->long_name, infotext, ctx->sample_rate, ctx->channels, infobuf);
-+    stream_id, codec->long_name, infotext, ctx->sample_rate, ctx->ch_layout.nb_channels, infobuf);
- 
- 	scan_codecs[index] = codec -> id;
- 
--	av_init_packet(&packet);
-+	packet = av_packet_alloc();
- 
--	packet.data = buffer;
--	packet.size = buffer_size;
-+	packet->data = buffer;
-+	packet->size = buffer_size;
- 
- 	swr = swr_alloc();
- 
- 	*ebur128 = ebur128_init(
--		ctx -> channels, ctx -> sample_rate,
-+		ctx->ch_layout.nb_channels, ctx->sample_rate,
- 		EBUR128_MODE_S | EBUR128_MODE_I | EBUR128_MODE_LRA |
- 		EBUR128_MODE_SAMPLE_PEAK | EBUR128_MODE_TRUE_PEAK
- 	);
-@@ -222,10 +222,10 @@ int scan_file(const char *file, unsigned index) {
- 
- 	progress_bar(0, 0, 0, 0);
- 
--	while (av_read_frame(container, &packet) >= 0) {
--		if (packet.stream_index == stream_id) {
-+	while (av_read_frame(container, packet) >= 0) {
-+		if (packet->stream_index == stream_id) {
- 
--      rc = avcodec_send_packet(ctx, &packet);
-+      rc = avcodec_send_packet(ctx, packet);
-       if (rc < 0) {
-         err_printf("Error while sending a packet to the decoder");
-         break;
-@@ -252,7 +252,7 @@ int scan_file(const char *file, unsigned index) {
-       av_frame_unref(frame);
-     }
- 
--		av_packet_unref(&packet);
-+		av_packet_unref(packet);
- 	}
- 
-   // complete progress bar for very short files (only cosmetic)
-@@ -263,9 +263,11 @@ int scan_file(const char *file, unsigned index) {
- 
- 	av_frame_free(&frame);
- 
-+        av_packet_free(&packet);
-+
- 	swr_free(&swr);
- 
--	avcodec_close(ctx);
-+	avcodec_free_context(&ctx);
- 
- 	avformat_close_input(&container);
- 
-@@ -413,12 +415,12 @@ static void scan_frame(ebur128_state *ebur128, AVFrame *frame,
- 	int                 out_linesize;
- 	enum AVSampleFormat out_fmt = AV_SAMPLE_FMT_S16;
- 
--	av_opt_set_channel_layout(swr, "in_channel_layout", frame -> channel_layout, 0);
--	av_opt_set_channel_layout(swr, "out_channel_layout", frame -> channel_layout, 0);
-+	av_opt_set_chlayout(swr, "in_chlayout", &frame->ch_layout, 0);
-+	av_opt_set_chlayout(swr, "out_chlayout", &frame->ch_layout, 0);
- 
-   // add channel count to properly handle .wav reading
--  av_opt_set_int(swr, "in_channel_count",  frame -> channels, 0);
--  av_opt_set_int(swr, "out_channel_count", frame -> channels, 0);
-+  av_opt_set_int(swr, "in_channel_count",  frame->ch_layout.nb_channels, 0);
-+  av_opt_set_int(swr, "out_channel_count", frame->ch_layout.nb_channels, 0);
- 
-   av_opt_set_int(swr, "in_sample_rate", frame -> sample_rate, 0);
-   av_opt_set_int(swr, "out_sample_rate", frame -> sample_rate, 0);
-@@ -434,7 +436,7 @@ static void scan_frame(ebur128_state *ebur128, AVFrame *frame,
- 	}
- 
- 	out_size = av_samples_get_buffer_size(
--		&out_linesize, frame -> channels, frame -> nb_samples, out_fmt, 0
-+		&out_linesize, frame->ch_layout.nb_channels, frame->nb_samples, out_fmt, 0
- 	);
- 
- 	out_data = av_malloc(out_size);
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6c5b9544f868..9716192bb3f5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4141,8 +4141,6 @@ with pkgs;
 
   lolcat = callPackage ../tools/misc/lolcat { };
 
-  loudgain = callPackage ../tools/audio/loudgain/default.nix { };
-
   lsyncd = callPackage ../applications/networking/sync/lsyncd {
     lua = lua5_2_compat;
   };
