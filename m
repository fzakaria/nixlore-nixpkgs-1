From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use cuda_compat drivers when available
Date: Fri, 24 Nov 2023 12:16:28 +0000
Message-ID: <267247.c1825593523@nixpkgs.nixlore.dev>
In-Reply-To: <267247@nixpkgs.nixlore.dev>
References: <267247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267247#issuecomment-1825593523
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thought: in jetpack-nixos, `libcuda.so` of the driver (taken from `l4t-cuda`) has the libnvrm* linked directly with the right absolute path. This is why, although those aren't currently put in `/run/opengl-driver`, the default 11.4 driver still works fine.

Could we do the same thing with the one from the compat library, and patch its libnvrm* dependencies directly with the right paths? It might be made more complicated by the fact that the `l4t` packages packaged by jetpack-nixos aren't in Nixpkgs, though. So maybe as a second step, but for now, going with the original (impure) plan?

Another solution, fully on the jetpack-nixos side: we can control what goes in the `/run/opengl-driver` easily. In fact, this is my current patch to bring the libnvrm* there (in one of jetpack-nixos' module):

```diff
     hardware.opengl.package = pkgs.nvidia-jetpack.l4t-3d-core;
     hardware.opengl.extraPackages = with pkgs.nvidia-jetpack; [
+      # l4t-core provides the libnvrm_gpu.so and libnvrm_mem.so, which are
+      # otherwise missing when using cuda_compat for the time being. Ideally,
+      # they should probably be directly set in a DT_NEEDED entry, as is the
+      # case currently with the `libcuda.so` provided by l4t-cuda
+      l4t-core
       l4t-cuda
       l4t-nvsci # cuda may use nvsci
       l4t-gbm l4t-wayland
```

I wonder if doing something as dumb as including `cuda_compat` instead of `l4t-cuda` there would do the trick.
