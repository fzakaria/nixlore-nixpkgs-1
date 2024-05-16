From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama 0.1.31 -> 0.1.33
Date: Thu, 16 May 2024 05:03:04 +0000
Message-ID: <309330.c2114033347@nixpkgs.nixlore.dev>
In-Reply-To: <309330@nixpkgs.nixlore.dev>
References: <309330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309330#issuecomment-2114033347
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure if "crash" means it exits with an error or without, but I have never seen it crash really. It either works if I run it with the environment variable and the necessary `hardware.opengl.extraPackages` or it falls back to CPU without crashing.

I seem to remember testing it a few weeks ago and it crashing without any output/logs/error, somewhat like a segfault or linker error (from unavailable libs). However, my current testing has never had this outcome either, so I'm not sure if it's a false memory, or if I confused crashing as an outcome of a different experiment as being the result of removing the lib check, or if a different ollama version had different behavior in this regard. You can probably safely ignore that comment, as it seems to be irrelevant/outdated/false. My apologies for the confusion.

I tried adding the packages from your `hardware.opengl.extraPackages` into both the ollama package's `runtimeLibs` and into my `hardware.opengl.extraPackages`, and I tried this both with and without `HSA_OVERRIDE_GFX_VERSION` set. Unfortunately, I've still been unable to get ollama to use rocm. It seems that my ability to contribute to figuring this out will be greatly reduced as ollama seems simply unwilling to run rocm on my machine.

However, since this seems to work right for you it may work right for others, so it's probably worth putting these changes in whatever version ends up getting into unstable to at least allow correct functionality for some users.

Could you try removing everything from your `hardware.opengl.extraPackages` and adding that into the ollama package's `runtimeLibs` to see if that correctly exposes those libraries to ollama?

``` diff
   runtimeLibs = lib.optionals enableRocm
     (rocmLibs ++ [
       rocmPackages.rocm-smi
+      rocmPackages.clr.icd
+      rocmPackages.rocm-comgr
+      rocmPackages.rocm-runtime
+      pkgs.rocm-opencl-icd
+      pkgs.rocm-opencl-runtime
+      pkgs.libva
+      pkgs.vaapiVdpau
+      pkgs.libvdpau-va-gl
+      pkgs.amdvlk
     ])
   ++ lib.optionals enableCuda [
     linuxPackages.nvidia_x11
   ];
```

If that works, then try removing libraries to find the minimum necessary libraries for ollama to function correctly. That way someone can use ollama without having to first add anything into their `hardware.opengl.extraPackages`, as the package will be self-contained.

Thank you for all your help with this.
