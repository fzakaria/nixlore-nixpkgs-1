From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cosmic-greeter: init; nixos/cosmic: init
Date: Tue, 25 Mar 2025 18:01:27 +0000
Message-ID: <392837.rc2012656966@nixpkgs.nixlore.dev>
In-Reply-To: <392837.patch.14d55c19b584@nixpkgs.nixlore.dev>
References: <392837@nixpkgs.nixlore.dev> <392837.patch.14d55c19b584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392837#discussion_r2012656966
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -0,0 +1,173 @@
> [...]
> +        enable = true;
> +        extraPortals = with pkgs; [
> +          xdg-desktop-portal-cosmic
> +          xdg-desktop-portal-gtk
> +        ];
> +        configPackages = lib.mkDefault ([
> +          pkgs.xdg-desktop-portal-cosmic
> +        ]);

Redundant parentheses here, can be removed too

```suggestion
        configPackages = lib.mkDefault [ pkgs.xdg-desktop-portal-cosmic ];
```
