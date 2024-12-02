From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ananicy: disable ananicy-cpp's BPF on hardened kernels, cleanup
Date: Mon, 02 Dec 2024 03:14:31 +0000
Message-ID: <331722.rc1865170192@nixpkgs.nixlore.dev>
In-Reply-To: <331722.rc1704418779@nixpkgs.nixlore.dev>
References: <331722@nixpkgs.nixlore.dev> <331722.rc1704418779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331722#discussion_r1865170192
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ananicy.nix b/nixos/modules/services/misc/ananicy.nix
> @@ -1,85 +1,119 @@
> [...]
> +    lib.concatMapStringsSep "\n" (l: builtins.toJSON l) cfg.extraCgroups
> +  );
> +  servicename =
> +    if ((lib.getName cfg.package) == (lib.getName pkgs.ananicy-pp)) then "ananicy-cpp" else "ananicy";
> +  # Ananicy-CPP with BPF is not supported on hardened kernels https://github.com/NixOS/nixpkgs/issues/327382
> +  finalPackage =
> +    if (servicename == "ananicy-cpp" && config.boot.kernelPackages.isHardened) then
> +      (cfg.package { withBpf = false; })

> > Though a better idea is probably to add `withBpf` as a service option.
> 
> No, because it just duplicates the package override.

I've made an issue, so we won't misuse this already merged PR. https://github.com/NixOS/nixpkgs/issues/360957
