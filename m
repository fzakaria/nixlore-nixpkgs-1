From: "outfoxxed" <outfoxxed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlandPlugins.hy3: init at 0.32.0
Date: Wed, 08 Nov 2023 21:56:11 +0000
Message-ID: <265288.rc1387242924@nixpkgs.nixlore.dev>
In-Reply-To: <265288.patch.8222fa33b338@nixpkgs.nixlore.dev>
References: <265288@nixpkgs.nixlore.dev> <265288.patch.8222fa33b338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265288#discussion_r1387242924
X-GitHub-Login: outfoxxed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland/plugins.nix b/pkgs/applications/window-managers/hyprwm/hyprland/plugins.nix
> @@ -0,0 +1,51 @@
> [...]
> +        ++ (a.nativeBuildInputs or [ ]);
> +      buildInputs = [ hyprland ]
> +        ++ hyprland.buildInputs
> +        ++ (a.buildInputs or [ ]);
> +      meta = a.meta // {
> +        description = a.meta.description ++
> +          ". Plugins can be installed via a plugin entry in the hyprland NixOS option or home-manager config.";
> +      };

There is no nixos option for this because it can only be specified inside the config. I'd also write it as `\n\n<text>`
