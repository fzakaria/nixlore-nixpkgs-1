From: "anders130" <anders130@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel 6.x: Hardware Acceleration fails on Wayland on Electron apps and Chromium browsers
Date: Thu, 04 Sep 2025 07:43:49 +0000
Message-ID: <382612.c3252347004@nixpkgs.nixlore.dev>
In-Reply-To: <382612@nixpkgs.nixlore.dev>
References: <382612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382612#issuecomment-3252347004
X-GitHub-Login: anders130
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just yesterday, **vesktop** started throwing errors when I try to screenshare:
vesktop logs
`[39306:0903/223013.012993:ERROR:egl_dmabuf.cc(609)] Failed to record frame: Error creating EGLImage - EGL_BAD_MATCH
[39306:0903/223013.013008:ERROR:shared_screencast_stream.cc(951)] Dropping DMA-BUF modifier: 144115188757872388 and trying to renegotiate stream parameters
[39306:0903/223014.012792:ERROR:egl_dmabuf.cc(609)] Failed to record frame: Error creating EGLImage - EGL_BAD_MATCH
[39306:0903/223014.012806:ERROR:shared_screencast_stream.cc(951)] Dropping DMA-BUF modifier: 144115188757856004 and trying to renegotiate stream parameters
[39306:0903/223015.007538:ERROR:egl_dmabuf.cc(609)] Failed to record frame: Error creating EGLImage - EGL_BAD_MATCH
[39306:0903/223015.007558:ERROR:shared_screencast_stream.cc(951)] Dropping DMA-BUF modifier: 144115188757659396 and trying to renegotiate stream parameters
`

Is this related to this issue?
I am on **NixOS 25.05.20250829.41d292b (Warbler)**
with **Linux 6.12.44**
and Window-Manager: **hyprland 0.50.1**

Note: OBS and firefox still do screenshare just fine. Also discord's screenshare via the chromium browser is broken as well:

chromium logs
`[36482:36525:0903/222045.276417:ERROR:net/cert/ev_root_ca_metadata.cc:162] Failed to decode OID: 0 [36482:36482:0903/222045.477469:ERROR:mojo/public/cpp/bindings/lib/interface_endpoint_client.cc:732] Message 0 rejected by interface blink.mojom.WidgetHost [36482:36862:0903/222139.339211:ERROR:third_party/webrtc/modules/desktop_capture/linux/wayland/egl_dmabuf.cc:621] Failed to record frame: Error creating EGLImage - EGL_BAD_MATCH [36482:36862:0903/222139.339224:ERROR:third_party/webrtc/modules/desktop_capture/linux/wayland/shared_screencast_stream.cc:973] Dropping DMA-BUF modifier: 144115188757659396 and trying to renegotiate stream parameters [36482:36862:0903/222139.347228:ERROR:third_party/webrtc/modules/desktop_capture/linux/wayland/egl_dmabuf.cc:621] Failed to record frame: Error creating EGLImage - EGL_BAD_MATCH [36482:36862:0903/222139.347236:ERROR:third_party/webrtc/modules/desktop_capture/linux/wayland/shared_screencast_stream.cc:973] Dropping DMA-BUF modifier: 144115188757659396 and trying to renegotiate stream parameters 'loop->recurse > 0' failed at ../src/pipewire/thread-loop.c:425 pw_thread_loop_wait() [36482:36870:0903/222143.027184:ERROR:third_party/webrtc/modules/desktop_capture/linux/wayland/egl_dmabuf.cc:621] Failed to record frame: Error creating EGLImage - EGL_BAD_MATCH [36482:36870:0903/222143.027206:ERROR:third_party/webrtc/modules/desktop_capture/linux/wayland/shared_screencast_stream.cc:973] Dropping DMA-BUF modifier: 144115188757659396 and trying to renegotiate stream parameters
`
