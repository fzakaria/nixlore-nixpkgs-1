From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp: fix QR code scanning
Date: Wed, 11 Jun 2025 03:18:28 +0000
Message-ID: <415533.rc2139115423@nixpkgs.nixlore.dev>
In-Reply-To: <415533.rc2139095786@nixpkgs.nixlore.dev>
References: <415533@nixpkgs.nixlore.dev> <415533.rc2139095786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415533#discussion_r2139115423
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warp/package.nix b/pkgs/by-name/wa/warp/package.nix
> @@ -17,6 +17,7 @@
>    gtk4,
>    libadwaita,
>    zbar,
> +  libcamera,

```
0:00:00.122477166 52487      0x839b700 WARN                  ladspa gstladspa.c:509:plugin_init:<plugin106> no LADSPA plugins found, check LADSPA_PATH
0:00:00.143894924 52487      0x839b700 WARN              cudaloader gstcudaloader.cpp:363:gst_cuda_load_library_once_func: Could not open library libcuda.so.1, /run/opengl-driver/lib/libcuda.so.1: cannot open shared object file: No such file or directory
0:00:00.197634783 52487      0x839b700 WARN                 default gstsfelement.c:97:gst_sf_create_audio_template_caps: format 0x120000: 'AVR (Audio Visual Research)' is not mapped
0:00:00.197647718 52487      0x839b700 WARN                 default gstsfelement.c:97:gst_sf_create_audio_template_caps: format 0x180000: 'CAF (Apple Core Audio File)' is not mapped
0:00:00.197654160 52487      0x839b700 WARN                 default gstsfelement.c:97:gst_sf_create_audio_template_caps: format 0x100000: 'HTK (HMM Tool Kit)' is not mapped
0:00:00.197658708 52487      0x839b700 WARN                 default gstsfelement.c:97:gst_sf_create_audio_template_caps: format 0xc0000: 'MAT4 (GNU Octave 2.0 / Matlab 4.2)' is not mapped
0:00:00.197662385 52487      0x839b700 WARN                 default gstsfelement.c:97:gst_sf_create_audio_template_caps: format 0xd0000: 'MAT5 (GNU Octave 2.1 / Matlab 5.0)' is not mapped
0:00:00.197665892 52487      0x839b700 WARN                 default gstsfelement.c:97:gst_sf_create_audio_template_caps: format 0x210000: 'MPC (Akai MPC 2k)' is not mapped
0:00:00.197669398 52487      0x839b700 WARN                 default gstsfelement.c:97:gst_sf_create_audio_template_caps: format 0x230000: 'MPEG-1/2 Audio' is not mapped
0:00:00.197673156 52487      0x839b700 WARN                 default gstsfelement.c:97:gst_sf_create_audio_template_caps: format 0xe0000: 'PVF (Portable Voice Format)' is not mapped
0:00:00.197677023 52487      0x839b700 WARN                 default gstsfelement.c:97:gst_sf_create_audio_template_caps: format 0x160000: 'SD2 (Sound Designer II)' is not mapped
0:00:00.197681151 52487      0x839b700 WARN                 default gstsfelement.c:97:gst_sf_create_audio_template_caps: format 0x190000: 'WVE (Psion Series 3)' is not mapped
0:00:00.241272605 52487      0x839b700 WARN                vafilter gstvafilter.c:1774:gst_va_filter_has_compose:<vafilter0> VPP does not support alpha blending
0:00:00.569570802 52444 0x7cf2bc003690 WARN              aggregator gstaggregator.c:2312:gst_aggregator_query_latency_unlocked:<muxer> Latency query failed
0:00:00.569666493 52444 0x7cf2bc001ef0 FIXME                default gstutils.c:4169:gst_element_decorate_stream_id_internal:<preview-appsrc> Creating random stream-id, consider implementing a deterministic way of creating a stream-id
0:00:00.569698874 52444 0x7cf2bc002430 FIXME                default gstutils.c:4169:gst_element_decorate_stream_id_internal:<camerasrc-real-src-actual-src-pipewir> Creating random stream-id, consider implementing a deterministic way of creating a stream-id
0:00:00.572440855 52444 0x7cf23c019e80 FIXME              glcontext gstglcontext.c:2041:gst_gl_wrapped_context_get_config:<glwrappedcontext0> wrapped context could not retrieve config. The application may be missing a call to gst_gl_context_fill_info() or the specific platform implemention is not implemented for retrieving the config from a wrapped OpenGL context.
0:00:00.640726148 52444 0x7cf1c0007e40 WARN             pipewiresrc gstpipewiresrc.c:748:on_state_changed:<camerasrc-real-src-actual-src-pipewir> error: stream error: can't negotiate buffers on port
0:00:00.646456294 52444 0x7cf2bc002430 WARN                GST_PADS gstpad.c:4416:gst_pad_peer_query:<src-crop:src> could not send sticky events
0:00:00.646589225 52444 0x592e0562afe0 WARN                filesink gstfilesink.c:501:gst_file_sink_open_file:<videobin-filesink> error: No file name specified for writing.
0:00:00.646610806 52444 0x592e0562afe0 WARN                basesink gstbasesink.c:5902:gst_base_sink_change_state:<videobin-filesink> error: Failed to start
0:00:00.646623610 52444 0x592e0562afe0 WARN                     bin gstbin.c:2816:reset_state:<videobin-filesink> Failed to switch back down to READY
0:00:00.646631575 52444 0x7cf2bc002430 WARN                 basesrc gstbasesrc.c:3187:gst_base_src_loop:<camerasrc-real-src-actual-src-pipewir> error: Internal data stream error.
0:00:00.646637316 52444 0x7cf2bc002430 WARN                 basesrc gstbasesrc.c:3187:gst_base_src_loop:<camerasrc-real-src-actual-src-pipewir> error: streaming stopped, reason not-negotiated (-4)
 ERROR aperture::viewfinder > Could not start camerabin: Element failed to change its state
 ERROR aperture::viewfinder > Bus Error from Some("/GstCameraBin:camerabin0/GstWrapperCameraBinSrc:camerasrc/GstAutoVideoSrc:camerasrc-real-src/GstPipeWireSrc:camerasrc-real-src-actual-src-pipewir")
stream error: can't negotiate buffers on port
Some("../src/gst/gstpipewiresrc.c(748): on_state_changed (): /GstCameraBin:camerabin0/GstWrapperCameraBinSrc:camerasrc/GstAutoVideoSrc:camerasrc-real-src/GstPipeWireSrc:camerasrc-real-src-actual-src-pipewir")
 ERROR aperture::viewfinder > Bus Error from Some("/GstCameraBin:camerabin0/GstFileSink:videobin-filesink")
No file name specified for writing.
Some("../plugins/elements/gstfilesink.c(501): gst_file_sink_open_file (): /GstCameraBin:camerabin0/GstFileSink:videobin-filesink")
 ERROR aperture::viewfinder > Bus Error from Some("/GstCameraBin:camerabin0/GstFileSink:videobin-filesink")
GStreamer error: state change failed and some element failed to post a proper error message with the reason for the failure.
Some("../libs/gst/base/gstbasesink.c(5902): gst_base_sink_change_state (): /GstCameraBin:camerabin0/GstFileSink:videobin-filesink:\nFailed to start")
 ERROR aperture::viewfinder > Bus Error from Some("/GstCameraBin:camerabin0/GstWrapperCameraBinSrc:camerasrc/GstAutoVideoSrc:camerasrc-real-src/GstPipeWireSrc:camerasrc-real-src-actual-src-pipewir")
Internal data stream error.
Some("../libs/gst/base/gstbasesrc.c(3187): gst_base_src_loop (): /GstCameraBin:camerabin0/GstWrapperCameraBinSrc:camerasrc/GstAutoVideoSrc:camerasrc-real-src/GstPipeWireSrc:camerasrc-real-src-actual-src-pipewir:\nstreaming stopped, reason not-negotiated (-4)")
 ERROR aperture::viewfinder > Previous camerabin state changed failed: Element failed to change its state
0:00:00.697320661 52444 0x7cf2bc002c10 WARN              aggregator gstaggregator.c:2312:gst_aggregator_query_latency_unlocked:<muxer> Latency query failed
0:00:00.697485342 52444 0x592e0562afe0 WARN                filesink gstfilesink.c:501:gst_file_sink_open_file:<videobin-filesink> error: No file name specified for writing.
0:00:00.697498687 52444 0x592e0562afe0 WARN                basesink gstbasesink.c:5902:gst_base_sink_change_state:<videobin-filesink> error: Failed to start
0:00:00.697506802 52444 0x592e0562afe0 WARN                     bin gstbin.c:2816:reset_state:<videobin-filesink> Failed to switch back down to READY
 ERROR aperture::viewfinder > Could not start camerabin: Element failed to change its state
 ERROR aperture::viewfinder > Bus Error from Some("/GstCameraBin:camerabin0/GstFileSink:videobin-filesink")
No file name specified for writing.
Some("../plugins/elements/gstfilesink.c(501): gst_file_sink_open_file (): /GstCameraBin:camerabin0/GstFileSink:videobin-filesink")
 ERROR aperture::viewfinder > Bus Error from Some("/GstCameraBin:camerabin0/GstFileSink:videobin-filesink")
GStreamer error: state change failed and some element failed to post a proper error message with the reason for the failure.
Some("../libs/gst/base/gstbasesink.c(5902): gst_base_sink_change_state (): /GstCameraBin:camerabin0/GstFileSink:videobin-filesink:\nFailed to start")
```
I think `stream error: can't negotiate buffers on port` is the main issue here
