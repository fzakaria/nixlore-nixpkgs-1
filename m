From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Wed, 07 Feb 2024 07:37:19 +0000
Message-ID: <268378.rc1481008801@nixpkgs.nixlore.dev>
In-Reply-To: <268378.patch.df48d10e6694@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev> <268378.patch.df48d10e6694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1481008801
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/comfyui.nix b/nixos/modules/services/web-apps/comfyui.nix
> @@ -0,0 +1,139 @@
> [...]
> +        Group = cfg.group;
> +        ExecStart = let
> +          args = cli.toGNUCommandLine {} {
> +            cpu = cfg.useCPU;
> +            port = cfg.port;
> +          };
> +        in ''
> +          ${mkComfyUIPackage cfg}/bin/comfyui ${toString args} ${cfg.extraArgs}

would like to see `getExe` used here if possible, not sure how compatible that is with this here though.
