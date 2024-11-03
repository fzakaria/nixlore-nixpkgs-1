From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop.tg_owt: 0-unstable-2024-08-04 -> 0-unstable-2024-10-28
Date: Sun, 03 Nov 2024 10:30:51 +0000
Message-ID: <353220.c2453376143@nixpkgs.nixlore.dev>
In-Reply-To: <353220@nixpkgs.nixlore.dev>
References: <353220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353220#issuecomment-2453376143
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It mostly just has the reordered_opaque patch integrated
```diff
 git diff dc17143230b5519f3c1a8da0079e00566bd4c5a8..8198c4d8b91e22d68eb5c7327fd408e3b6abcc79
diff --git a/cmake/init_target.cmake b/cmake/init_target.cmake
index f3d7ba9c..9fa33c87 100644
--- a/cmake/init_target.cmake
+++ b/cmake/init_target.cmake
@@ -44,23 +44,25 @@ function(init_target target_name) # init_target(my_target folder_name)
             HAVE_SSE2
         )
 
-        target_compile_options(${target_name}
-        PRIVATE
-            /W1
-            /wd4715 # not all control paths return a value.
-            /wd4244 # 'initializing' conversion from .. to .., possible loss of data.
-            /wd4838 # conversion from .. to .. requires a narrowing conversion.
-            /wd4305 # 'return': truncation from 'int' to 'bool'.
-            /wd4068 # unknown pragma 'clang'
+        if (MSVC) # implies not MINGW
+            target_compile_options(${target_name}
+            PRIVATE
+                /W1
+                /wd4715 # not all control paths return a value.
+                /wd4244 # 'initializing' conversion from .. to .., possible loss of data.
+                /wd4838 # conversion from .. to .. requires a narrowing conversion.
+                /wd4305 # 'return': truncation from 'int' to 'bool'.
+                /wd4068 # unknown pragma 'clang'
 
-            # C++20: enum-s used as constants in WebRTC code.
-            /wd5055 # operator 'X': deprecated between enumerations and floating-point types
+                # C++20: enum-s used as constants in WebRTC code.
+                /wd5055 # operator 'X': deprecated between enumerations and floating-point types
 
-            /MP     # Enable multi process build.
-            /EHsc   # Catch C++ exceptions only, extern C functions never throw a C++ exception.
-            # /Zc:wchar_t- # don't tread wchar_t as builtin type
-            /Zi
-        )
+                /MP     # Enable multi process build.
+                /EHsc   # Catch C++ exceptions only, extern C functions never throw a C++ exception.
+                # /Zc:wchar_t- # don't tread wchar_t as builtin type
+                /Zi
+            )
+        endif()
     else()
         if (APPLE)
             target_compile_options(${target_name}
@@ -105,7 +107,7 @@ function(init_feature_target target_name feature)
     init_target(${target_name})
 
     set(option "")
-    if (WIN32)
+    if (MSVC)
         if (${feature} STREQUAL "avx")
             set(option /arch:AVX)
         elseif (${feature} STREQUAL "avx2")
diff --git a/src/modules/congestion_controller/goog_cc/loss_based_bwe_v2.h b/src/modules/congestion_controller/goog_cc/loss_based_bwe_v2.h
index 34c96c66..52673c94 100644
--- a/src/modules/congestion_controller/goog_cc/loss_based_bwe_v2.h
+++ b/src/modules/congestion_controller/goog_cc/loss_based_bwe_v2.h
@@ -86,6 +86,7 @@ class LossBasedBweV2 {
   };
 
   struct Config {
+    Config() {};
     double bandwidth_rampup_upper_bound_factor = 0.0;
     double bandwidth_rampup_upper_bound_factor_in_hold = 0;
     double bandwidth_rampup_hold_threshold = 0;
diff --git a/src/modules/video_coding/codecs/h264/h264_decoder_impl.cc b/src/modules/video_coding/codecs/h264/h264_decoder_impl.cc
index 98c55a21..644c54f3 100644
--- a/src/modules/video_coding/codecs/h264/h264_decoder_impl.cc
+++ b/src/modules/video_coding/codecs/h264/h264_decoder_impl.cc
@@ -233,7 +233,6 @@ int H264DecoderImpl::AVGetBuffer2(AVCodecContext* context,
   int total_size = y_size + 2 * uv_size;
 
   av_frame->format = context->pix_fmt;
-  av_frame->reordered_opaque = context->reordered_opaque;
 
   // Create a VideoFrame object, to keep a reference to the buffer.
   // TODO(nisse): The VideoFrame's timestamp and rotation info is not used.
@@ -381,8 +380,6 @@ int32_t H264DecoderImpl::Decode(const EncodedImage& input_image,
     return WEBRTC_VIDEO_CODEC_ERROR;
   }
   packet->size = static_cast<int>(input_image.size());
-  int64_t frame_timestamp_us = input_image.ntp_time_ms_ * 1000;  // ms -> μs
-  av_context_->reordered_opaque = frame_timestamp_us;
 
   int result = avcodec_send_packet(av_context_.get(), packet.get());
 
@@ -399,10 +396,6 @@ int32_t H264DecoderImpl::Decode(const EncodedImage& input_image,
     return WEBRTC_VIDEO_CODEC_ERROR;
   }
 
-  // We don't expect reordering. Decoded frame timestamp should match
-  // the input one.
-  RTC_DCHECK_EQ(av_frame_->reordered_opaque, frame_timestamp_us);
-
   // TODO(sakal): Maybe it is possible to get QP directly from FFmpeg.
   h264_bitstream_parser_.ParseBitstream(input_image);
   absl::optional<int> qp = h264_bitstream_parser_.GetLastSliceQp();
```
