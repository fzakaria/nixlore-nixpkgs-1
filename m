From: "accelbread" <accelbread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Snapshot cannot play camera stream
Date: Mon, 27 Nov 2023 04:30:14 +0000
Message-ID: <261217.c1827108541@nixpkgs.nixlore.dev>
In-Reply-To: <261217@nixpkgs.nixlore.dev>
References: <261217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261217#issuecomment-1827108541
X-GitHub-Login: accelbread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing this as well on nixos-unstable.

Snapshot fails to load camera but Cheese works.

This is the Snapshot output I'm getting:
```
2023-11-27T04:29:36.731714Z  INFO snapshot::application::imp: Snapshot (org.gnome.Snapshot)    
2023-11-27T04:29:36.731729Z  INFO snapshot::application::imp: Version: 45.0    
2023-11-27T04:29:36.731734Z  INFO snapshot::application::imp: Datadir: /nix/store/3jn3nmf7kbrgnrfnlvrq494nhaqv1xzy-snapshot-45.0/share/snapshot    
2023-11-27T04:29:36.942503Z  INFO ashpd::desktop::request: Creating a org.freedesktop.portal.Request /org/freedesktop/portal/desktop/request/1_137/ashpd_GuFy0PKGEB
2023-11-27T04:29:36.943785Z  INFO ashpd::desktop::request: Received signal 'Response' on 'org.freedesktop.portal.Request'
2023-11-27T04:29:36.943807Z  INFO ashpd::proxy: Calling method org.freedesktop.portal.Camera:OpenPipeWireRemote
0:00:00.154152797 55239 0x6d13a80034c0 FIXME                default gstutils.c:4036:gst_pad_create_stream_id_internal:<preview-appsrc:src> Creating random stream-id, consider implementing a deterministic way of creating a stream-id
0:00:00.154274622 55239 0x6d13a8003750 FIXME                default gstutils.c:4036:gst_pad_create_stream_id_internal:<camerasrc-real-src-actual-src-pipewir:src> Creating random stream-id, consider implementing a deterministic way of creating a stream-id
0:00:00.155131856 55239 0x6d12e0011000 FIXME              glcontext gstglcontext.c:2038:gst_gl_wrapped_context_get_config:<glwrappedcontext0> wrapped context could not retrieve config. The application may be missing a call to gst_gl_context_fill_info() or the specific platform implemention is not implemented for retrieving the config from a wrapped OpenGL context.
0:00:00.752375437 55239 0x6d13140031c0 WARN             pipewiresrc gstpipewiresrc.c:685:on_state_changed:<camerasrc-real-src-actual-src-pipewir> error: stream error: no more input formats
0:00:00.752418745 55239 0x6d13140031c0 WARN             pipewiresrc gstpipewiresrc.c:685:on_state_changed:<camerasrc-real-src-actual-src-pipewir> error: stream error: no more input formats
0:00:00.752475122 55239 0x6d13a8003750 WARN                 basesrc gstbasesrc.c:3132:gst_base_src_loop:<camerasrc-real-src-actual-src-pipewir> error: Internal data stream error.
0:00:00.752488772 55239 0x6d13a8003750 WARN                 basesrc gstbasesrc.c:3132:gst_base_src_loop:<camerasrc-real-src-actual-src-pipewir> error: streaming stopped, reason not-negotiated (-4)
2023-11-27T04:29:37.568532Z ERROR aperture::viewfinder: Could not start camerabin: Element failed to change its state    
2023-11-27T04:29:37.570635Z ERROR aperture::viewfinder: Could not start camerabin: Element failed to change its state    
2023-11-27T04:29:37.571483Z ERROR aperture::viewfinder: Could not start camerabin: Element failed to change its state    
2023-11-27T04:29:37.571976Z ERROR aperture::viewfinder: Bus Error from Some("/GstCameraBin:camerabin0/GstWrapperCameraBinSrc:camerasrc/GstAutoVideoSrc:camerasrc-real-src/GstPipeWireSrc:camerasrc-real-src-actual-src-pipewir")
stream error: no more input formats
Some("../src/gst/gstpipewiresrc.c(685): on_state_changed (): /GstCameraBin:camerabin0/GstWrapperCameraBinSrc:camerasrc/GstAutoVideoSrc:camerasrc-real-src/GstPipeWireSrc:camerasrc-real-src-actual-src-pipewir")    
2023-11-27T04:29:37.571994Z ERROR aperture::viewfinder: Bus Error from Some("/GstCameraBin:camerabin0/GstWrapperCameraBinSrc:camerasrc/GstAutoVideoSrc:camerasrc-real-src/GstPipeWireSrc:camerasrc-real-src-actual-src-pipewir")
stream error: no more input formats
Some("../src/gst/gstpipewiresrc.c(685): on_state_changed (): /GstCameraBin:camerabin0/GstWrapperCameraBinSrc:camerasrc/GstAutoVideoSrc:camerasrc-real-src/GstPipeWireSrc:camerasrc-real-src-actual-src-pipewir")    
2023-11-27T04:29:37.572010Z ERROR aperture::viewfinder: Bus Error from Some("/GstCameraBin:camerabin0/GstWrapperCameraBinSrc:camerasrc/GstAutoVideoSrc:camerasrc-real-src/GstPipeWireSrc:camerasrc-real-src-actual-src-pipewir")
Internal data stream error.
Some("../libs/gst/base/gstbasesrc.c(3132): gst_base_src_loop (): /GstCameraBin:camerabin0/GstWrapperCameraBinSrc:camerasrc/GstAutoVideoSrc:camerasrc-real-src/GstPipeWireSrc:camerasrc-real-src-actual-src-pipewir:\nstreaming stopped, reason not-negotiated (-4)")    
```
