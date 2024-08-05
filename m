From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ananicy: disable ananicy-cpp's BPF on hardened kernels, cleanup
Date: Mon, 05 Aug 2024 17:15:06 +0000
Message-ID: <331722.rc1704418779@nixpkgs.nixlore.dev>
In-Reply-To: <331722.patch.2cf503296924@nixpkgs.nixlore.dev>
References: <331722@nixpkgs.nixlore.dev> <331722.patch.2cf503296924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331722#discussion_r1704418779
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

Calling package works? I've tried in repl and it doesn't. I assume this should be `cfg.package.override { withBpf = false; }`.

The problem is that this makes it's impossible to override `withBpf` to `true`. There is a way to make bpf version work on hardened (explained in the linked issue), and I intend to apply this on my system and use bpf version of ananicy-cpp.

I couldn't find if there's a way to check whether the argument was overriden? We could add this functionality to `makeOverridable`.

Though a better idea is probably to add `withBpf` as a service option.
