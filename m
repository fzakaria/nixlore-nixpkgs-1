From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfce.xfce4-settings: add integration with colord and fix Upower
Date: Thu, 27 Jun 2024 23:58:09 +0000
Message-ID: <323010.rc1657936714@nixpkgs.nixlore.dev>
In-Reply-To: <323010.patch.baa17b510a4a@nixpkgs.nixlore.dev>
References: <323010@nixpkgs.nixlore.dev> <323010.patch.baa17b510a4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323010#discussion_r1657936714
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/core/xfce4-settings/default.nix b/pkgs/desktops/xfce/core/xfce4-settings/default.nix
> @@ -29,15 +32,18 @@ mkXfceDerivation {
> [...]
>  
>    configureFlags = [
>      "--enable-pluggable-dialogs"
>      "--enable-sound-settings"
> -  ];
> +  ]
> +  ++ lib.optional withUpower [ "--enable-upower-glib" ]
> +  ++ lib.optional withColord [ "--enable-colord" ];

Same as above for the `lib.optionals` vs `lib.optional` thing.
