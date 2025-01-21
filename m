From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [egl, nvidia] `osu-lazer` returns `libEGL warning: egl: failed to create dri2 screen`
Date: Tue, 21 Jan 2025 23:34:00 +0000
Message-ID: <372135.c2605956676@nixpkgs.nixlore.dev>
In-Reply-To: <372135@nixpkgs.nixlore.dev>
References: <372135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372135#issuecomment-2605956676
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, forcing matters with `--ozone-platform=wayland` and `_EGL_VENDOR_LIBRARY_FILENAMES=/run/opengl-driver/share/glvnd/egl_vendor.d/10_nvidia.json` gives me the following errors:

```console
Unsupported modifier, resource creation failed.
[37755:0122/002905.445989:ERROR:gbm_pixmap_wayland.cc(82)] Cannot create bo with format= RGBA_8888 and usage=SCANOUT
Unsupported modifier, resource creation failed.
[37755:0122/002905.446029:ERROR:gbm_pixmap_wayland.cc(82)] Cannot create bo with format= RGBA_8888 and usage=GPU_READ
[37755:0122/002905.446042:ERROR:shared_image_factory.cc(926)] CreateSharedImage: could not create backing.
[37755:0122/002905.446057:ERROR:shared_image_factory.cc(758)] DestroySharedImage: Could not find shared image mailbox
[37755:0122/002905.446093:ERROR:gpu_service_impl.cc(1089)] Exiting GPU process because some drivers can't recover from errors. GPU process will restart shortly.
[37715:0122/002905.462709:ERROR:gpu_process_host.cc(991)] GPU process exited unexpectedly: exit_code=8704
```

Which reminds me of a problem I encountered quite a while ago, where the nvidia driver can READ from linear buffers, but cannot WRITE to them. And since the error mentions `SCANOUT` and `GPU_READ` that seems suspicious.
