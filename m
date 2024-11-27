From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Wed, 27 Nov 2024 10:08:22 +0000
Message-ID: <332699.rc1860376414@nixpkgs.nixlore.dev>
In-Reply-To: <332699.rc1848777340@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.rc1848777340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1860376414
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/finance/taler/common.nix b/nixos/modules/services/finance/taler/common.nix
> @@ -0,0 +1,117 @@
> [...]
> +      };
> +    };
> +
> +    networking.firewall = lib.mkIf cfg.openFirewall {
> +      allowedTCPPorts = [ cfg.settings."${talerComponent}".PORT ];
> +    };
> +
> +    environment.systemPackages = [ cfg.package ];

[taler-exchange](https://github.com/NixOS/nixpkgs/blob/6b88838224de5b86f449e9d01755eae4efe4a1e4/pkgs/by-name/ta/taler-exchange/package.nix#L57) and [taler-merchant](https://github.com/NixOS/nixpkgs/blob/6b88838224de5b86f449e9d01755eae4efe4a1e4/pkgs/by-name/ta/taler-merchant/package.nix#L54) already have gnunet as a runtime dependency, so it shouldn't be a problem here. Did you have an issue running some commands?
