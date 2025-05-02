From: "Paul TREHIOU" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] sudachi: init at 1.0.15
Date: Fri, 02 May 2025 21:45:49 +0000
Message-ID: <403752.patch.8eeb84bc2ae6@nixpkgs.nixlore.dev>
In-Reply-To: <403752@nixpkgs.nixlore.dev>
References: <403752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403752/commits/8eeb84bc2ae65cdfba392f2b82830ae97b89eab9
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/yuzu/default.nix  |  68 +++++++
 .../yuzu/fix-libavcodec-function.patch        | 183 ++++++++++++++++++
 .../yuzu/fix-libavcodec-import.patch          |  11 ++
 .../fix-sudachi-guest-memory-namespace.patch  |  15 ++
 .../emulators/yuzu/fix-sudachi-window.patch   |  24 +++
 pkgs/applications/emulators/yuzu/generic.nix  |   7 +
 pkgs/top-level/all-packages.nix               |   1 +
 7 files changed, 309 insertions(+)
 create mode 100644 pkgs/applications/emulators/yuzu/fix-libavcodec-function.patch
 create mode 100644 pkgs/applications/emulators/yuzu/fix-libavcodec-import.patch
 create mode 100644 pkgs/applications/emulators/yuzu/fix-sudachi-guest-memory-namespace.patch
 create mode 100644 pkgs/applications/emulators/yuzu/fix-sudachi-window.patch

diff --git a/pkgs/applications/emulators/yuzu/default.nix b/pkgs/applications/emulators/yuzu/default.nix
index ff5bcd66a35f..a9a2e98ed8fd 100644
--- a/pkgs/applications/emulators/yuzu/default.nix
+++ b/pkgs/applications/emulators/yuzu/default.nix
@@ -4,6 +4,10 @@
   fetchpatch,
   fetchFromGitea,
   fmt_11,
+  fetchzip,
+  git,
+  dos2unix,
+  sdl3,
 }:
 
 {
@@ -86,4 +90,68 @@
       mainProgram = "citron";
     }
   );
+
+  sudachi = callPackage ./generic.nix (
+    let
+      version = "1.0.15";
+    in
+    {
+      forkName = "sudachi";
+      inherit version;
+      source = fetchzip {
+        url = "https://github.com/emuplace/sudachi.emuplace.app/releases/download/v${version}/latest.zip";
+        hash = "sha256-9qfDtuJWE4KpCY7RFXw/VdYOR0bNe+80afO7/FJ+Cog=";
+        stripRoot = false;
+        nativeBuildInputs = [
+          git
+          dos2unix
+        ];
+        postFetch = ''
+          pushd $out
+          # Patches will fail to apply because of line endings
+          find . -type f -print0 | xargs -0 dos2unix
+
+          # Restore submodules from .gitmodules file
+          # https://stackoverflow.com/a/11258810
+          git init
+          git config -f .gitmodules --get-regexp '^submodule\..*\.path$' |
+              while read path_key local_path
+              do
+                  url_key=$(echo $path_key | sed 's/\.path/.url/')
+                  url=$(git config -f .gitmodules --get "$url_key")
+                  rmdir $local_path
+                  git submodule add $url $local_path
+              done
+          # Fetch nested submodules
+          git submodule update --init --recursive
+
+          # Fix submodules versions
+          (cd externals/cpp-jwt && git checkout 4a970bc302d671476122cbc6b43cc89fbf4a96ec)
+
+          # Remove .git dirs
+          find . -name .git -type f -exec rm -rf {} +
+          rm -rf .git/
+        '';
+      };
+      patches = [
+        # Add explicit cast for CRC checksum value
+        ./fix-udp-protocol.patch
+        # Updates suppressed diagnostics
+        ./fix-aarch64-linux-build.patch
+        # Revert imports to codec.h
+        ./fix-libavcodec-import.patch
+        # Revert libav function usage
+        ./fix-libavcodec-function.patch
+        # Fix code mistakes
+        # from https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=sudachi
+        ./fix-sudachi-window.patch
+        ./fix-sudachi-guest-memory-namespace.patch
+      ];
+      cmakeFlagsPrefix = "SUDACHI";
+      udevFileName = "72-sudachi-input.rules";
+      SDL2 = sdl3;
+      homepage = "https://sudachi.emuplace.app/";
+      mainProgram = "sudachi";
+    }
+  );
 }
diff --git a/pkgs/applications/emulators/yuzu/fix-libavcodec-function.patch b/pkgs/applications/emulators/yuzu/fix-libavcodec-function.patch
new file mode 100644
index 000000000000..8ebb2a095f69
--- /dev/null
+++ b/pkgs/applications/emulators/yuzu/fix-libavcodec-function.patch
@@ -0,0 +1,183 @@
+--- a/src/video_core/host1x/ffmpeg/ffmpeg.cpp
++++ b/src/video_core/host1x/ffmpeg/ffmpeg.cpp
+@@ -218,6 +218,165 @@
+     return true;
+ }
+ 
++// Nasty but allows linux builds to pass.
++// Requires double checks when FFMPEG gets updated.
++// Hopefully a future FFMPEG update will all and expose a solution in the public API.
++namespace {
++
++typedef struct FFCodecDefault {
++    const char* key;
++    const char* value;
++} FFCodecDefault;
++
++typedef struct FFCodec {
++    /**
++     * The public AVCodec. See codec.h for it.
++     */
++    AVCodec p;
++
++    /**
++     * Internal codec capabilities FF_CODEC_CAP_*.
++     */
++    unsigned caps_internal : 29;
++
++    /**
++     * This field determines the type of the codec (decoder/encoder)
++     * and also the exact callback cb implemented by the codec.
++     * cb_type uses enum FFCodecType values.
++     */
++    unsigned cb_type : 3;
++
++    int priv_data_size;
++    /**
++     * @name Frame-level threading support functions
++     * @{
++     */
++    /**
++     * Copy necessary context variables from a previous thread context to the current one.
++     * If not defined, the next thread will start automatically; otherwise, the codec
++     * must call ff_thread_finish_setup().
++     *
++     * dst and src will (rarely) point to the same context, in which case memcpy should be skipped.
++     */
++    int (*update_thread_context)(struct AVCodecContext* dst, const struct AVCodecContext* src);
++
++    /**
++     * Copy variables back to the user-facing context
++     */
++    int (*update_thread_context_for_user)(struct AVCodecContext* dst,
++                                          const struct AVCodecContext* src);
++    /** @} */
++
++    /**
++     * Private codec-specific defaults.
++     */
++    const FFCodecDefault* defaults;
++
++    /**
++     * Initialize codec static data, called from av_codec_iterate().
++     *
++     * This is not intended for time consuming operations as it is
++     * run for every codec regardless of that codec being used.
++     */
++    void (*init_static_data)(struct FFCodec* codec);
++
++    int (*init)(struct AVCodecContext*);
++
++    union {
++        /**
++         * Decode to an AVFrame.
++         * cb is in this state if cb_type is FF_CODEC_CB_TYPE_DECODE.
++         *
++         * @param      avctx          codec context
++         * @param[out] frame          AVFrame for output
++         * @param[out] got_frame_ptr  decoder sets to 0 or 1 to indicate that
++         *                            a non-empty frame was returned in frame.
++         * @param[in]  avpkt          AVPacket containing the data to be decoded
++         * @return amount of bytes read from the packet on success,
++         *         negative error code on failure
++         */
++        int (*decode)(struct AVCodecContext* avctx, struct AVFrame* frame, int* got_frame_ptr,
++                      struct AVPacket* avpkt);
++        /**
++         * Decode subtitle data to an AVSubtitle.
++         * cb is in this state if cb_type is FF_CODEC_CB_TYPE_DECODE_SUB.
++         *
++         * Apart from that this is like the decode callback.
++         */
++        int (*decode_sub)(struct AVCodecContext* avctx, struct AVSubtitle* sub, int* got_frame_ptr,
++                          const struct AVPacket* avpkt);
++        /**
++         * Decode API with decoupled packet/frame dataflow.
++         * cb is in this state if cb_type is FF_CODEC_CB_TYPE_RECEIVE_FRAME.
++         *
++         * This function is called to get one output frame. It should call
++         * ff_decode_get_packet() to obtain input data.
++         */
++        int (*receive_frame)(struct AVCodecContext* avctx, struct AVFrame* frame);
++        /**
++         * Encode data to an AVPacket.
++         * cb is in this state if cb_type is FF_CODEC_CB_TYPE_ENCODE
++         *
++         * @param      avctx          codec context
++         * @param[out] avpkt          output AVPacket
++         * @param[in]  frame          AVFrame containing the input to be encoded
++         * @param[out] got_packet_ptr encoder sets to 0 or 1 to indicate that a
++         *                            non-empty packet was returned in avpkt.
++         * @return 0 on success, negative error code on failure
++         */
++        int (*encode)(struct AVCodecContext* avctx, struct AVPacket* avpkt,
++                      const struct AVFrame* frame, int* got_packet_ptr);
++        /**
++         * Encode subtitles to a raw buffer.
++         * cb is in this state if cb_type is FF_CODEC_CB_TYPE_ENCODE_SUB.
++         */
++        int (*encode_sub)(struct AVCodecContext* avctx, uint8_t* buf, int buf_size,
++                          const struct AVSubtitle* sub);
++        /**
++         * Encode API with decoupled frame/packet dataflow.
++         * cb is in this state if cb_type is FF_CODEC_CB_TYPE_RECEIVE_PACKET.
++         *
++         * This function is called to get one output packet.
++         * It should call ff_encode_get_frame() to obtain input data.
++         */
++        int (*receive_packet)(struct AVCodecContext* avctx, struct AVPacket* avpkt);
++    } cb;
++
++    int (*close)(struct AVCodecContext*);
++
++    /**
++     * Flush buffers.
++     * Will be called when seeking
++     */
++    void (*flush)(struct AVCodecContext*);
++
++    /**
++     * Decoding only, a comma-separated list of bitstream filters to apply to
++     * packets before decoding.
++     */
++    const char* bsfs;
++
++    /**
++     * Array of pointers to hardware configurations supported by the codec,
++     * or NULL if no hardware supported.  The array is terminated by a NULL
++     * pointer.
++     *
++     * The user can only access this field via avcodec_get_hw_config().
++     */
++    const struct AVCodecHWConfigInternal* const* hw_configs;
++
++    /**
++     * List of supported codec_tags, terminated by FF_CODEC_TAGS_END.
++     */
++    const uint32_t* codec_tags;
++} FFCodec;
++
++static av_always_inline const FFCodec* ffcodec(const AVCodec* codec) {
++    return (const FFCodec*)codec;
++}
++
++} // namespace
++
+ bool DecoderContext::SendPacket(const Packet& packet) {
+     m_temp_frame = std::make_shared<Frame>();
+     m_got_frame = 0;
+@@ -306,12 +465,8 @@
+     }
+ 
+ #if defined(FF_API_INTERLACED_FRAME) || LIBAVUTIL_VERSION_MAJOR >= 59
+-    if (m_temp_frame->GetFrame()->flags & AV_FRAME_FLAG_INTERLACED)
+-        m_temp_frame->GetFrame()->flags &= ~AV_FRAME_FLAG_INTERLACED;
+-    else
+-        m_temp_frame->GetFrame()->flags |= AV_FRAME_FLAG_INTERLACED;
+-#else
+-    m_temp_frame->GetFrame()->interlaced_frame = !m_temp_frame->GetFrame()->interlaced_frame;
++    m_temp_frame->GetFrame()->interlaced_frame =
++        (m_temp_frame->GetFrame()->flags & AV_FRAME_FLAG_INTERLACED) != 0;
+ #endif
+     return std::move(m_temp_frame);
+ }
\ No newline at end of file
diff --git a/pkgs/applications/emulators/yuzu/fix-libavcodec-import.patch b/pkgs/applications/emulators/yuzu/fix-libavcodec-import.patch
new file mode 100644
index 000000000000..dc1993da4a53
--- /dev/null
+++ b/pkgs/applications/emulators/yuzu/fix-libavcodec-import.patch
@@ -0,0 +1,11 @@
+--- a/src/video_core/host1x/ffmpeg/ffmpeg.h
++++ b/src/video_core/host1x/ffmpeg/ffmpeg.h
+@@ -22,7 +22,7 @@
+ #include <libavcodec/avcodec.h>
+ #include <libavutil/opt.h>
+ #ifndef ANDROID
+-#include <libavcodec/codec_internal.h>
++#include <libavcodec/codec.h>
+ #endif
+ 
+ #if defined(__GNUC__) || defined(__clang__)
\ No newline at end of file
diff --git a/pkgs/applications/emulators/yuzu/fix-sudachi-guest-memory-namespace.patch b/pkgs/applications/emulators/yuzu/fix-sudachi-guest-memory-namespace.patch
new file mode 100644
index 000000000000..adee893a4cb9
--- /dev/null
+++ b/pkgs/applications/emulators/yuzu/fix-sudachi-guest-memory-namespace.patch
@@ -0,0 +1,15 @@
+--- a/src/core/guest_memory.h
++++ b/src/core/guest_memory.h
+@@ -31,7 +31,6 @@
+     UnsafeReadCachedWrite = UnsafeReadWrite | Cached,
+ };
+ 
+-namespace {
+ template <typename M, typename T, GuestMemoryFlags FLAGS>
+ class GuestMemory {
+     using iterator = T*;
+@@ -221,4 +220,3 @@
+ };
+ } // namespace
+ 
+-} // namespace Core::Memory
diff --git a/pkgs/applications/emulators/yuzu/fix-sudachi-window.patch b/pkgs/applications/emulators/yuzu/fix-sudachi-window.patch
new file mode 100644
index 000000000000..4da775417f1b
--- /dev/null
+++ b/pkgs/applications/emulators/yuzu/fix-sudachi-window.patch
@@ -0,0 +1,24 @@
+--- a/src/sudachi_cmd/emu_window/emu_window_sdl3_vk.cpp
++++ b/src/sudachi_cmd/emu_window/emu_window_sdl3_vk.cpp
+@@ -40,17 +40,17 @@
+ #elif defined(SDL_PLATFORM_LINUX)
+     if (SDL_strcmp(SDL_GetCurrentVideoDriver(), "x11") == 0) {
+         Display* xdisplay = (Display*)SDL_GetPointerProperty(
+-            SDL_GetWindowProperties(window), SDL_PROP_WINDOW_X11_DISPLAY_POINTER, NULL);
+-        Window xwindow = (Window)SDL_GetNumberProperty(SDL_GetWindowProperties(window),
++            SDL_GetWindowProperties(render_window), SDL_PROP_WINDOW_X11_DISPLAY_POINTER, NULL);
++        Window xwindow = (Window)SDL_GetNumberProperty(SDL_GetWindowProperties(render_window),
+                                                        SDL_PROP_WINDOW_X11_WINDOW_NUMBER, 0);
+         window_info.type = Core::Frontend::WindowSystemType::X11;
+         window_info.display_connection = xdisplay;
+         window_info.render_surface = reinterpret_cast<void*>(xwindow);
+     } else if (SDL_strcmp(SDL_GetCurrentVideoDriver(), "wayland") == 0) {
+         struct wl_display* display = (struct wl_display*)SDL_GetPointerProperty(
+-            SDL_GetWindowProperties(window), SDL_PROP_WINDOW_WAYLAND_DISPLAY_POINTER, NULL);
++            SDL_GetWindowProperties(render_window), SDL_PROP_WINDOW_WAYLAND_DISPLAY_POINTER, NULL);
+         struct wl_surface* surface = (struct wl_surface*)SDL_GetPointerProperty(
+-            SDL_GetWindowProperties(window), SDL_PROP_WINDOW_WAYLAND_SURFACE_POINTER, NULL);
++            SDL_GetWindowProperties(render_window), SDL_PROP_WINDOW_WAYLAND_SURFACE_POINTER, NULL);
+         window_info.type = Core::Frontend::WindowSystemType::Wayland;
+         window_info.display_connection = display;
+         window_info.render_surface = reinterpret_cast<void*>(surface);
\ No newline at end of file
diff --git a/pkgs/applications/emulators/yuzu/generic.nix b/pkgs/applications/emulators/yuzu/generic.nix
index a65a1083f1cb..697c6f390653 100644
--- a/pkgs/applications/emulators/yuzu/generic.nix
+++ b/pkgs/applications/emulators/yuzu/generic.nix
@@ -155,6 +155,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     (lib.cmakeBool "ENABLE_QT6" true)
     (lib.cmakeBool "ENABLE_QT_TRANSLATION" true)
+    (lib.cmakeBool "ENABLE_LIBUSB" false)
 
     # use system libraries
     # NB: "external" here means "from the externals/ directory in the source",
@@ -164,6 +165,12 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "${cmakeFlagsPrefix}_USE_EXTERNAL_VULKAN_UTILITY_LIBRARIES" false)
     (lib.cmakeBool "${cmakeFlagsPrefix}_USE_EXTERNAL_VULKAN_SPIRV_TOOLS" false)
 
+    # Sudachi specific flags
+    (lib.cmakeBool "${cmakeFlagsPrefix}_USE_EXTERNAL_SDL3" false)
+    (lib.cmakeBool "${cmakeFlagsPrefix}_USE_BUNDLED_SDL3" false)
+    (lib.cmakeBool "USE_SDL3_FROM_EXTERNALS" false)
+    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-Wno-unused-variable")
+
     # don't check for missing submodules
     (lib.cmakeBool "${cmakeFlagsPrefix}_CHECK_SUBMODULES" false)
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f7bcc6d840f2..3b4aaad80800 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16862,6 +16862,7 @@ with pkgs;
   inherit (callPackage ../applications/emulators/yuzu { })
     citron-emu
     torzu
+    sudachi
     ;
 
   zap-chip-gui = zap-chip.override { withGui = true; };
