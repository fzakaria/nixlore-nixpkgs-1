From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprlandPlugins.hyprgrass: init at 0.7.0, wf-touch: init at 0-unstable-2021-03-19
Date: Wed, 10 Jul 2024 08:12:00 +0000
Message-ID: <325572.rc1671825743@nixpkgs.nixlore.dev>
In-Reply-To: <325572.rc1671573225@nixpkgs.nixlore.dev>
References: <325572@nixpkgs.nixlore.dev> <325572.rc1671573225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325572#discussion_r1671825743
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wf/wf-touch/package.nix b/pkgs/by-name/wf/wf-touch/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Touchscreen gesture library";
> +    homepage = "https://github.com/WayfireWM/wf-touch";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ donovanglover ];
> +    platforms = lib.platforms.all;

Unix also includes Darwin, no? Should be just Linux + *BSD. We should also change the platforms for Hyprland etc. Then we could use `hyprland.meta.platforms` in all plugins.
