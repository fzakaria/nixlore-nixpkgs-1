From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Wed, 27 Nov 2024 14:19:57 +0000
Message-ID: <332699.rc1860752365@nixpkgs.nixlore.dev>
In-Reply-To: <332699.rc1848777340@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.rc1848777340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1860752365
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

I see. Well, the module doesn't really depend on this to work, so I think it would be better if we fix this in the packages themselves, instead.

**Edit:** Opened a PR for this in https://github.com/NixOS/nixpkgs/pull/359602
