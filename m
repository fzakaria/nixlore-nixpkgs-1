From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amdgpu: add kernelModule.patches option
Date: Mon, 29 Sep 2025 12:56:13 +0000
Message-ID: <419624.c3346790782@nixpkgs.nixlore.dev>
In-Reply-To: <419624@nixpkgs.nixlore.dev>
References: <419624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419624#issuecomment-3346790782
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to be clear that I disapprove of adding this option to NixOS. This is a big gun that we should not be giving to users.

However, If you *do* want to build an in-tree module out of tree, I believe we can do a lot better than what's listed [on the wiki as of writing](https://wiki.nixos.org/wiki/Linux_kernel#Packaging_a_single_kernel_module), or as written in this PR. This is what I've come up with:

```nix
{
  fetchpatch,
  kernel,
  kernelModuleMakeFlags,
  stdenv,
}:

stdenv.mkDerivation {
  pname = "amdgpu";
  inherit (kernel) version src hardeningDisable;

  enableParallelBuilding = true;

  patches = [
    # ...
  ];

  nativeBuildInputs = kernel.moduleBuildDependencies;

  makeFlags = kernelModuleMakeFlags ++ [
    "INSTALL_MOD_PATH=$(out)"
    "M=$(PWD)/drivers/gpu/drm/amd/amdgpu/"
  ];

  buildFlags = [ "modules" ];
  installTargets = [ "modules_install" ];
}
```

I am pretty certain this not a supported configuration. However, AFAICT this should achieve the same as `amdgpu-kernel-module.nix` while being a lot cleaner (no mysterious copying random files), and works for cross compilation (thanks to `kernelModuleMakeFlags`).

If you need a patched amdgpu.ko, or really any patched module, please help me test this out. Thanks. I want to replace what's on the wiki with something like this, but I have no AMD hardware, let alone any that needs a patched amdgpu kernel module, and cannot test this use case.
