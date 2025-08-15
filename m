From: "Lillecarl" <Lillecarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kernel: cannot control the modules load order
Date: Fri, 15 Aug 2025 12:35:06 +0000
Message-ID: <420419.c3191403817@nixpkgs.nixlore.dev>
In-Reply-To: <420419@nixpkgs.nixlore.dev>
References: <420419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420419#issuecomment-3191403817
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @Janrupf 

```nix
boot.extraModprobeConfig = ''
  # Force GPU modules to be loaded after vfio
  softdep amdgpu pre: vfio vfio_pci
  softdep i915 pre: vfio vfio_pci
  softdep nvidia pre: vfio vfio_pci
'';
```

I bind nvidia to the vfio driver but I had to load i915 before vfio as well to get displays displaying. Added amdgpu in as an example as well, I don't know if it's required for that one.
