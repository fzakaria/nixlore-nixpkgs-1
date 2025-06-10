From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xenia-canary: init at 0-unstable-2025-06-07
Date: Tue, 10 Jun 2025 16:07:45 +0000
Message-ID: <415209.rc2138294722@nixpkgs.nixlore.dev>
In-Reply-To: <415209.patch.5616ef6f54ea@nixpkgs.nixlore.dev>
References: <415209@nixpkgs.nixlore.dev> <415209.patch.5616ef6f54ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415209#discussion_r2138294722
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xenia-canary/package.nix b/pkgs/by-name/xe/xenia-canary/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +      keywords = [ "xbox" ];
> +    })
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    cp -a ./build/bin/*/*/* $out/bin/

```suggestion
    find ./build/bin -mindepth 3 -maxdepth 3 -type f -executable -exec install -Dm755 {} -t $out/bin \;
```

This way it doesn't install these static libraries:

```
=> ls ./results/xenia-canary-x86_64-linux/bin/
libaes_128.a        liblibavcodec.a         libxenia-apu.a              libxenia-debug-ui.a    libxenia-hid-sdl.a        libxxhash.a
libcapstone.a       liblibavformat.a        libxenia-apu-nop.a          libxenia-gpu.a         libxenia-hid-skylander.a  libzarchive.a
libdiscord-rpc.a    liblibavutil.a          libxenia-apu-sdl.a          libxenia-gpu-null.a    libxenia-kernel.a         libzlib.a
libdxbc.a           libmspack.a             libxenia-base.a             libxenia-gpu-vulkan.a  libxenia-patcher.a        libzstd.a
libfmt.a            libpugixml.a            libxenia-core.a             libxenia-helper-sdl.a  libxenia-ui.a             xenia_canary
libglslang-spirv.a  libsnappy.a             libxenia-cpu.a              libxenia-hid.a         libxenia-ui-vulkan.a      xenia-gpu-shader-compiler
libimgui.a          libxenia-app-discord.a  libxenia-cpu-backend-x64.a  libxenia-hid-nop.a     libxenia-vfs.a
```

Test if it still works. I don't know if there are some magic to dlopen them, but I don't think there should be.
