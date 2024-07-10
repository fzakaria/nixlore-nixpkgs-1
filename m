From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: Install git if flake support is enabled
Date: Wed, 10 Jul 2024 21:20:24 +0000
Message-ID: <326020.rc1673034676@nixpkgs.nixlore.dev>
In-Reply-To: <326020.rc1672725972@nixpkgs.nixlore.dev>
References: <326020@nixpkgs.nixlore.dev> <326020.rc1672725972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326020#discussion_r1673034676
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
> @@ -386,5 +387,12 @@ in
>          )
>        );
>      };
> +
> +    # Enable git if flake support is enabled
> +    programs.git = mkIf (builtins.match ".*flakes.*" cfg.extraOptions != null) ({

While that might work for `nix.conf`, I’m more worried about the bottom of the slippery slope where we’re trying to parse XML in Nix to handle niceties for people who explicitly opted out of the configuration system…

The whole point of NixOS having structured configuration is that if people buy into it their configuration can be processed in a structured way.
