From: "jobs62" <jobs62@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfce.xfce4-settings: add integration with colord and fix Upower
Date: Fri, 28 Jun 2024 06:21:16 +0000
Message-ID: <323010.rc1658214319@nixpkgs.nixlore.dev>
In-Reply-To: <323010.rc1657936511@nixpkgs.nixlore.dev>
References: <323010@nixpkgs.nixlore.dev> <323010.rc1657936511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323010#discussion_r1658214319
X-GitHub-Login: jobs62
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/core/xfce4-settings/default.nix b/pkgs/desktops/xfce/core/xfce4-settings/default.nix
> @@ -29,15 +32,18 @@ mkXfceDerivation {
> [...]
>      libxklavier
> -    upower
>      xf86inputlibinput
>      xfconf
> -  ];
> +  ]
> +  ++ lib.optional withUpower [ upower.dev ]
> +  ++ lib.optional withColord [ colord.dev ];

Oh, i didn't knew that. Thanks for the tip
