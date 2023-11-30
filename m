From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/terminfo: ignore broken packages in all-terminfo test
Date: Thu, 30 Nov 2023 19:18:03 +0000
Message-ID: <271160.rc1411159836@nixpkgs.nixlore.dev>
In-Reply-To: <271160@nixpkgs.nixlore.dev>
References: <271160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271160#discussion_r1411159836
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/terminfo.nix b/nixos/modules/config/terminfo.nix
> @@ -45,7 +44,8 @@ with lib;
>        tmux
>        wezterm
>        yaft
> -    ]));
> +    ] ++
> +    lib.optional ("aarch64-linux" != pkgs.system) contour));

```suggestion
    lib.optional (!contour.meta.broken) contour));
```

Generally i prefer to stick with a single source of truth
