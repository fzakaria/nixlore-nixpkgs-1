From: "jankaifer" <jankaifer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Keymapp
Date: Sat, 18 Nov 2023 11:03:28 +0000
Message-ID: <266113.c1817477377@nixpkgs.nixlore.dev>
In-Reply-To: <266113@nixpkgs.nixlore.dev>
References: <266113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266113#issuecomment-1817477377
X-GitHub-Login: jankaifer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got all deps, it built succesfully, but it fails to start.
This is the derivation: https://github.com/JanKaifer/nixos/blob/6d8ad588dd07523299e45f62473e4c65887307e5/modules/custom-packages/keymapp.nix#L27-L39

And this is the error that I get when I start it (if also opens white empty window).
```bash
$ keymapp
Overriding existing handler for signal 10. Set JSC_SIGNAL_FOR_GC if you want WebKit to use a different signal
src/nv_gbm.c:99: GBM-DRV error (nv_gbm_bo_create): DRM_IOCTL_NVIDIA_GEM_ALLOC_NVKMS_MEMORY failed (ret=-1)

Failed to create GBM buffer of size 1400x600: Invalid argument
src/nv_gbm.c:99: GBM-DRV error (nv_gbm_bo_create): DRM_IOCTL_NVIDIA_GEM_ALLOC_NVKMS_MEMORY failed (ret=-1)

Failed to create GBM buffer of size 1400x600: Invalid argument
src/nv_gbm.c:99: GBM-DRV error (nv_gbm_bo_create): DRM_IOCTL_NVIDIA_GEM_ALLOC_NVKMS_MEMORY failed (ret=-1)

Failed to create GBM buffer of size 1400x600: Invalid argument
Failed to create EGL images for DMABufs with file descriptors -1, -1 and -1
```

I have system with nvidia gpu, will try it later on non-nvidia system.

Investigating ...
