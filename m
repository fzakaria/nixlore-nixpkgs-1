From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp: fix QR code scanning
Date: Wed, 11 Jun 2025 03:13:33 +0000
Message-ID: <415533.rc2139112265@nixpkgs.nixlore.dev>
In-Reply-To: <415533.rc2139095786@nixpkgs.nixlore.dev>
References: <415533@nixpkgs.nixlore.dev> <415533.rc2139095786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415533#discussion_r2139112265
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
 ERROR aperture::viewfinder > Could not start camerabin: Element failed to change its state
 ERROR aperture::viewfinder > Bus Error from Some("/GstCameraBin:camerabin0/GstFileSink:videobin-filesink")
No file name specified for writing.
Some("../plugins/elements/gstfilesink.c(501): gst_file_sink_open_file (): /GstCameraBin:camerabin0/GstFileSink:videobin-filesink")
 ERROR aperture::viewfinder > Bus Error from Some("/GstCameraBin:camerabin0/GstFileSink:videobin-filesink")
GStreamer error: state change failed and some element failed to post a proper error message with the reason for the failure.
Some("../libs/gst/base/gstbasesink.c(5902): gst_base_sink_change_state (): /GstCameraBin:camerabin0/GstFileSink:videobin-filesink:\nFailed to start")
```

While snapshot and cheese work for me
