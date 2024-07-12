From: "SoraTenshi" <SoraTenshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokyonight-gtk-theme: unstable-2023-05-31 -> 0-unstable-2024-06-27
Date: Fri, 12 Jul 2024 12:57:29 +0000
Message-ID: <323506.c2225526145@nixpkgs.nixlore.dev>
In-Reply-To: <323506@nixpkgs.nixlore.dev>
References: <323506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323506#issuecomment-2225526145
X-GitHub-Login: SoraTenshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It looks like this PR also ignored the "storm" variant? At least the theme is now broken on my flake, using the package `themechange` for gtk it also revealed this exact issue.
> 
> It was not a color variant. By the last version, the source project changed by introducing a script to generate other different tweaks. Look the helper:
> 
> ```
> -d, --dest DIR          Specify destination directory (Default: ~/.themes)
> -n, --name NAME         Specify theme name (Default: Tokyonight)
> -t, --theme VARIANT...  Specify theme color variant(s) [default|purple|pink|red|orange|yellow|green|teal|grey|all] (Default: blue)
> -c, --color VARIANT...  Specify color variant(s) [light|dark] (Default: All variants)
> -s, --size VARIANT...   Specify size variant [standard|compact] (Default: standard variant)
> 
> -l, --libadwaita        Link installed gtk-4.0 theme to config folder for all libadwaita app use this theme
> 
> -r, --remove,
> -u, --uninstall         Uninstall/Remove installed themes or links
> 
> --tweaks                Specify versions for tweaks
>                         1. [moon|storm]        Moon|Storm| ColorSchemes version
>                         2. black               Blackness color version
>                         3. float               Floating gnome-shell panel style
>                         4. outline             Windows with 2px outline style
> 
> -h, --help              Show help
> ```
> 
> `storm` must be retrieved by tweaks. If you agree, we can introduce a new variable in the .nix file and consider also tweaks, themes and size.

ah ok i see.
Yeah that'd make sense and i agree. Is it something i could help you with?
