From: "bastaynav" <bastaynav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-kvantum: unstable-2022-07-04 -> 0-unstable-2024-10-10
Date: Sat, 12 Oct 2024 18:07:16 +0000
Message-ID: <348071.rc1797745417@nixpkgs.nixlore.dev>
In-Reply-To: <348071.patch.8248bb94fa63@nixpkgs.nixlore.dev>
References: <348071@nixpkgs.nixlore.dev> <348071.patch.8248bb94fa63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348071#discussion_r1797745417
X-GitHub-Login: bastaynav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-kvantum/default.nix b/pkgs/data/themes/catppuccin-kvantum/default.nix
> @@ -2,37 +2,40 @@
> [...]
>        mkdir -p $out/share/Kvantum
> -      cp -a src/Catppuccin-${variant}-${accent} $out/share/Kvantum
> +      cp -a themes/catppuccin-${variant}-${accent} $out/share/Kvantum
>        runHook postInstall
>      '';
>  
> -    meta = with lib; {
> +  passthru.updateScript = unstableGitUpdater { };

```suggestion
    passthru.updateScript = unstableGitUpdater { };
```
