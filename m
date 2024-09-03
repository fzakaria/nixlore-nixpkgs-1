From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Tue, 03 Sep 2024 21:35:17 +0000
Message-ID: <332699.rc1742720564@nixpkgs.nixlore.dev>
In-Reply-To: <332699.r2278539735@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.r2278539735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1742720564
X-GitHub-Login: SuperSandro2000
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

Please use lib.getExe. Also after ExecStart should be no new line
