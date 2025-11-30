From: "zierf" <zierf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hardware acceleration for Chromium fails while Vulkan and VA-API are available
Date: Sun, 30 Nov 2025 18:02:09 +0000
Message-ID: <299773.c3592978205@nixpkgs.nixlore.dev>
In-Reply-To: <299773@nixpkgs.nixlore.dev>
References: <299773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299773#issuecomment-3592978205
X-GitHub-Login: zierf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately the tip of Darkflicker is outdated or not working for wayland desktops.
Running Brave in CLI shows an error that you have to run it without Vulkan or using `--ozone-platform=x11`.
The window isn't rendered correctly; it's essentially transparent and freezes the image of the window behind it.

Brave CLI Error Wayland Desktop
```SH
[21727:21727:1130/182142.549704:ERROR:chrome/browser/profiles/profile_attributes_storage.cc:1029] Failed to PNG encode the image.
[21727:21727:1130/182142.591520:ERROR:chrome/browser/ui/views/user_education/impl/browser_user_education_interface_impl.cc:154] Attempting to show IPH IPH_DiscardRing before browser initialization complete; IPH will not be shown.
[21727:21727:1130/182142.599444:ERROR:chrome/browser/ui/views/user_education/impl/browser_user_education_interface_impl.cc:154] Attempting to show IPH IPH_DiscardRing before browser initialization complete; IPH will not be shown.
[21727:21727:1130/182142.600596:ERROR:chrome/browser/ui/views/user_education/impl/browser_user_education_interface_impl.cc:154] Attempting to show IPH IPH_DiscardRing before browser initialization complete; IPH will not be shown.
[21727:21727:1130/182142.601586:ERROR:chrome/browser/ui/views/user_education/impl/browser_user_education_interface_impl.cc:154] Attempting to show IPH IPH_DiscardRing before browser initialization complete; IPH will not be shown.
[21727:21727:1130/182142.602570:ERROR:chrome/browser/ui/views/user_education/impl/browser_user_education_interface_impl.cc:154] Attempting to show IPH IPH_DiscardRing before browser initialization complete; IPH will not be shown.
[21727:21727:1130/182142.603564:ERROR:chrome/browser/ui/views/user_education/impl/browser_user_education_interface_impl.cc:154] Attempting to show IPH IPH_DiscardRing before browser initialization complete; IPH will not be shown.
[21727:21727:1130/182142.604748:ERROR:chrome/browser/ui/views/user_education/impl/browser_user_education_interface_impl.cc:154] Attempting to show IPH IPH_DiscardRing before browser initialization complete; IPH will not be shown.
[21727:21727:1130/182142.605785:ERROR:chrome/browser/ui/views/user_education/impl/browser_user_education_interface_impl.cc:154] Attempting to show IPH IPH_DiscardRing before browser initialization complete; IPH will not be shown.
[21727:21727:1130/182142.605894:ERROR:chrome/browser/ui/views/user_education/impl/browser_user_education_interface_impl.cc:154] Attempting to show IPH IPH_TabSearch before browser initialization complete; IPH will not be shown.
[21727:21727:1130/182142.606897:ERROR:chrome/browser/ui/views/user_education/impl/browser_user_education_interface_impl.cc:154] Attempting to show IPH IPH_DiscardRing before browser initialization complete; IPH will not be shown.
[21727:21727:1130/182142.606988:ERROR:chrome/browser/ui/views/user_education/impl/browser_user_education_interface_impl.cc:154] Attempting to show IPH IPH_TabSearch before browser initialization complete; IPH will not be shown.
[21727:21727:1130/182142.608386:ERROR:chrome/browser/ui/views/user_education/impl/browser_user_education_interface_impl.cc:154] Attempting to show IPH IPH_DiscardRing before browser initialization complete; IPH will not be shown.
[21727:21727:1130/182142.608482:ERROR:chrome/browser/ui/views/user_education/impl/browser_user_education_interface_impl.cc:154] Attempting to show IPH IPH_TabSearch before browser initialization complete; IPH will not be shown.
[21727:21727:1130/182142.609714:ERROR:chrome/browser/ui/views/user_education/impl/browser_user_education_interface_impl.cc:154] Attempting to show IPH IPH_DiscardRing before browser initialization complete; IPH will not be shown.
[21727:21727:1130/182142.609834:ERROR:chrome/browser/ui/views/user_education/impl/browser_user_education_interface_impl.cc:154] Attempting to show IPH IPH_TabSearch before browser initialization complete; IPH will not be shown.
[21769:21769:1130/182143.050551:ERROR:ui/ozone/platform/wayland/gpu/wayland_surface_factory.cc:250] '--ozone-platform=wayland' is not compatible with Vulkan. Consider switching to '--ozone-platform=x11' or disabling Vulkan
Warning: maxDynamicUniformBuffersPerPipelineLayout artificially reduced from 500000 to 16 to fit dynamic offset allocation limit.
Warning: maxDynamicStorageBuffersPerPipelineLayout artificially reduced from 500000 to 16 to fit dynamic offset allocation limit.
[21769:21769:1130/182145.899907:ERROR:ui/gl/egl_util.cc:92] EGL Driver message (Error) eglCreateContext: Requested version is not supported
Warning: eglCreateContext failed with EGL_BAD_ATTRIBUTE
 - While trying to discover a BackendType::OpenGL adapter.
    at CheckEGL (../../third_party/dawn/src/dawn/native/opengl/UtilsEGL.cpp:98)

Warning: maxDynamicUniformBuffersPerPipelineLayout artificially reduced from 72 to 16 to fit dynamic offset allocation limit.
Warning: maxDynamicStorageBuffersPerPipelineLayout artificially reduced from 64 to 16 to fit dynamic offset allocation limit.
```
I got my hardware acceleration working with this a while ago.
(for _google-chrome_, _brave_, _vivaldi_)
```SH
commandLineArgs = "--use-cmd-decoder=passthrough --enable-features=WaylandLinuxDrmSyncobj,AcceleratedVideoDecodeLinuxZeroCopyGL,AcceleratedVideoDecodeLinuxGL,VaapiOnNvidiaGPUs,AcceleratedVideoEncoder"
```
My Overlay to enable Hardware Acceleration for Chromium Based Browsers
```SH
{
  lib,
  ...
}:
(
  final: prev:
  let
    additionalArgs = lib.strings.concatStringsSep " " [
      "--gtk-version=4"
      # can't use DBUS API gnome-libsecret under KDE
      # kwallet6 with activated KeePassXC SecretService attempts creating new databases
      "--password-store=basic"
      # enable hardware acceleration
      "--use-cmd-decoder=passthrough"
      "--enable-features=WaylandLinuxDrmSyncobj,AcceleratedVideoDecodeLinuxZeroCopyGL,AcceleratedVideoDecodeLinuxGL,VaapiOnNvidiaGPUs,AcceleratedVideoEncoder"
    ];
  in
  {
    brave = prev.brave.override {
      commandLineArgs = "${additionalArgs}";
    };
    google-chrome = prev.google-chrome.override {
      commandLineArgs = "${additionalArgs}";
    };
    vivaldi = prev.vivaldi.override {
      proprietaryCodecs = true;
      enableWidevine = true;

      commandLineArgs = "${additionalArgs}";
    };
  }
)
```
Here are some of my `chrome://flags`, I don't think all of them are necessary (also enabled features like WebGPU and WebNN).

https://github.com/user-attachments/assets/52cf8d1b-4fce-4217-9f58-50b8d548a636

This way I can also play _h264/AVC_ and _h265/HEVC_ videos, as well as _AV1_ and _VP8/VP9_

https://github.com/user-attachments/assets/8023c3e9-80af-4a12-933c-bb69a0b12aec

[HTML5 audio/video tester](https://tools.woolyss.com/html5-audio-video-tester/)

---

__Video Codec Test Samles:__
- [HEVC Samples](https://lf-tk-sg.ibytedtos.com/obj/tcs-client-sg/resources/video_demo_hevc.html)
- [H.265 / HEVC / AC3 / E-AC3 / MKV Test Page](https://thorium.rocks/misc/h265-tester.html)
- [VP8/VP9 codec demo](https://base-n.de/webm/VP9%20Sample.html)

---

If hardware acceleration would now work with proper Vulkan support, that would be great.

However, I should also mention that spontaneous advertising pop-ups can lead to stutters and freezes when hardware acceleration is enabled.

On Twitch, for example, the stream video might suddenly freeze while you hear the audio of the advertisement. Or the ad starts correctly, but when switching back to the stream at the end, it gets stuck on a stuttering image.

I don't know to what extent this is related to insufficient support for hardware acceleration in Chromium or possibly also a problem with the NVIDIA drivers.
