From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium/Electron applications can no longer find libGL/etc.
Date: Wed, 22 Nov 2023 15:34:51 +0000
Message-ID: <269104.c1822998888@nixpkgs.nixlore.dev>
In-Reply-To: <269104@nixpkgs.nixlore.dev>
References: <269104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269104#issuecomment-1822998888
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a long few hours I can confirm that Chromium after 2c0a4f46b95cdd7403ff35f9c5a2a4805fc051f2 can no longer find either GL or Vulkan drivers. Before it, it resolves just fine. Cropped logs:

```
[3198826:3198826:1122/051504.976072:ERROR:angle_platform_impl.cc(44)] Display.cpp:1056 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1056 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[3198826:3198826:1122/051504.976117:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[3198826:3198826:1122/051504.976144:ERROR:gl_display.cc(795)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[3198826:3198826:1122/051504.976219:ERROR:angle_platform_impl.cc(44)] Display.cpp:1056 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1056 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[3198826:3198826:1122/051504.976251:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[3198826:3198826:1122/051504.976279:ERROR:gl_display.cc(795)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[3198826:3198826:1122/051504.976305:ERROR:gl_display.cc(829)] Initialization of all EGL display types failed.
[3198826:3198826:1122/051504.976329:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[3198826:3198826:1122/051504.977412:ERROR:viz_main_impl.cc(196)] Exiting GPU process due to errors during initialization
libva error: /run/opengl-driver/lib/dri/radeonsi_drv_video.so has no function __vaDriverInit_1_0
Warning: vkCreateInstance: Found no drivers!
Warning: vkCreateInstance failed with VK_ERROR_INCOMPATIBLE_DRIVER
    at CheckVkSuccessImpl (../../third_party/dawn/src/dawn/native/vulkan/VulkanError.cpp:88)
    at CreateVkInstance (../../third_party/dawn/src/dawn/native/vulkan/BackendVk.cpp:458)
    at Initialize (../../third_party/dawn/src/dawn/native/vulkan/BackendVk.cpp:344)
    at Create (../../third_party/dawn/src/dawn/native/vulkan/BackendVk.cpp:266)
    at operator() (../../third_party/dawn/src/dawn/native/vulkan/BackendVk.cpp:521)
```

If we fix the problem in Chromium it might make all of the Chromium based software work (at least the ones that override the Chromium derivation, like Electron.) However, it takes a really long time to re-compile, so testing this will take a while. I guess the best place to get ideas would be to pay close attention to what changed in the Cairo derivation.
