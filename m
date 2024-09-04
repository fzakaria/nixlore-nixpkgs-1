From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Wed, 04 Sep 2024 08:26:43 +0000
Message-ID: <332699.rc1743295788@nixpkgs.nixlore.dev>
In-Reply-To: <332699.rc1742720564@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.rc1742720564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1743295788
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/taler/exchange.nix b/nixos/modules/services/taler/exchange.nix
> @@ -0,0 +1,184 @@
> [...]
> +    systemd.services =
> +      lib.genAttrs (map (n: "taler-exchange-${n}") services) (name: {
> +        serviceConfig = {
> +          DynamicUser = true;
> +          User = name;
> +          Group = "taler-exchange"; # TODO refactor into constant
> +          ExecStart =
> +            "${this.package}/bin/${name} -c ${configFile}" + lib.optionalString this.debug " -L debug"; # TODO as a list?

This is already the case ([here](https://github.com/NixOS/nixpkgs/pull/332699/files#diff-7c8ae3dbbd2b175f1e5d71e2fe0876f8e4d5b285c5681a2948d3ba5023d6b6c2R156)).

As for the new line, this is how nixfmt formats this. What do you suggest to do instead?
