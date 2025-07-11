From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: refactor meta section
Date: Fri, 11 Jul 2025 14:16:03 +0000
Message-ID: <420574.rc2200855481@nixpkgs.nixlore.dev>
In-Reply-To: <420574.patch.c8d53b83e8cb@nixpkgs.nixlore.dev>
References: <420574@nixpkgs.nixlore.dev> <420574.patch.c8d53b83e8cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420574#discussion_r2200855481
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adwaita-icon-theme-legacy/package.nix b/pkgs/by-name/ad/adwaita-icon-theme-legacy/package.nix
> @@ -29,12 +29,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      description = "Fullcolor icon theme providing fallback for legacy apps";
>      homepage = "https://gitlab.gnome.org/GNOME/adwaita-icon-theme-legacy";
>      changelog = "https://gitlab.gnome.org/GNOME/adwaita-icon-theme-legacy/-/blob/${finalAttrs.version}/NEWS?ref_type=tags";
> -    license = licenses.cc-by-sa-30;
> -    teams = [ teams.gnome ];
> -    platforms = platforms.all;
> +    license = lib.licenses.cc-by-sa-30;
> +    teams = with lib.teams; [ gnome ];

This fixes eval for me:

```suggestion
    teams = [ lib.teams.gnome ];
```
