From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Wed, 27 Nov 2024 14:06:29 +0000
Message-ID: <332699.rc1860724796@nixpkgs.nixlore.dev>
In-Reply-To: <332699.rc1848777340@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.rc1848777340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1860724796
X-GitHub-Login: D4ndellion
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

`propagatedBuildInputs` won't patch the scripts in `$out/bin`, which include

* `taler-config` (uses gnunet-config)
* `taler-terms-generator` (uses taler-config)
* `taler-exchange-dbconfig` (uses taler-config)
* `taler-auditor-dbconfig`(uses taler-config)
* `taler-exchange-helper-measure-test-form` (uses taler-config)
* `taler-unified-setup.sh` (uses taler-config)

I dont know if the `dbconfig` ones are important, and the `taler-terms-generator` is blocked on https://github.com/NixOS/nixpkgs/pull/357535 anyways. (though I would consider that one kind of important)
