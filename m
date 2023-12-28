From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ryzen_smu: init at 0.1.5, ryzen_monitor_ng: init at 2.0.5
Date: Thu, 28 Dec 2023 00:26:12 +0000
Message-ID: <271342.rc1437304059@nixpkgs.nixlore.dev>
In-Reply-To: <271342.rc1430858541@nixpkgs.nixlore.dev>
References: <271342@nixpkgs.nixlore.dev> <271342.rc1430858541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271342#discussion_r1437304059
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/ryzen-smu.nix b/nixos/modules/hardware/ryzen-smu.nix
> @@ -0,0 +1,26 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;
> +
> +let
> +  cfg = config.hardware.ryzen_smu;
> +  ryzen_smu = config.boot.kernelPackages.ryzen_smu;

I know RyzenAdj only supports laptop CPUs (with a "U"?), so desktop CPU users can't use it. For example, my 5900x is not supported by RyzenAdj, as it is a desktop chip.

I am fairly sure RyzenAdj does not use `ryzen_smu` at all, [there is no reference to libsmu in the repo](https://github.com/search?q=repo%3AFlyGoat%2FRyzenAdj%20libsmu&type=code). RyzenAdj has it's own smu library: `ryzen_nb_smu`.

Rather than warning users when they happen to have one package installed, we probably need a wiki to recommend packages users can try. [The arch wiki is actually pretty good](https://wiki.archlinux.org/title/Ryzen), it mentions both RyzenAdj and ryzen_smu, and led me to a number of other ryzen utilities.
