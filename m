From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Fri, 27 Jun 2025 13:57:52 +0000
Message-ID: <416148.rc2172106053@nixpkgs.nixlore.dev>
In-Reply-To: <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2172106053
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,617 @@
> [...]
> +      };
> +      gerbilPort = lib.mkOption {
> +        type = lib.types.port;
> +        default = 3003;
> +        description = ''
> +          Specifies the port to listen on for Gerbil.
> +        '';
> +      };

This can be moved inside `cfg.settings`. Remember the `freeformType` in the `submodule` thing? You can add an `options` set alongside it to evaluate the value of the ports. It'd deduplicate the Nix camelCase options with the actual Pangolin options.
