From: "Janrupf" <Janrupf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kernel: cannot control the modules load order
Date: Sun, 29 Jun 2025 02:56:53 +0000
Message-ID: <420419.c3016251182@nixpkgs.nixlore.dev>
In-Reply-To: <420419@nixpkgs.nixlore.dev>
References: <420419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420419#issuecomment-3016251182
X-GitHub-Login: Janrupf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(As a workaround?) you can use the following:
```nix
boot.extraModprobeConfig = ''
  softdep late-module pre: early-module-1 early-module-2
'';
```

This makes `early-mopdule-1` and `early-module-2` load before `late-module` is loaded.
Use `modprobe --show-depends late-module` to see the module dependencies


**Looking for NVIDIA VFIO?:**
```nix
boot.extraModprobeConfig = ''
  # Force NVIDIA module to be loaded after vfio
  softdep nvidia pre: vfio vfio_pci
'';
```

Arguably this is even better than controlling the load order via the order of strings in the nix config.
