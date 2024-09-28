From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg/icons: add `fallbackThemes` option
Date: Sat, 28 Sep 2024 09:23:46 +0000
Message-ID: <345057.rc1779451620@nixpkgs.nixlore.dev>
In-Reply-To: <345057.patch.ce7068660a63@nixpkgs.nixlore.dev>
References: <345057@nixpkgs.nixlore.dev> <345057.patch.ce7068660a63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345057#discussion_r1779451620
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/icons.nix b/nixos/modules/config/xdg/icons.nix
> @@ -25,6 +33,15 @@
>        # Empty icon theme that contains index.theme file describing directories
>        # where toolkits should look for icons installed by apps.
>        pkgs.hicolor-icon-theme
> +    ] ++ lib.optionals (config.xdg.icons.fallbackThemes != []) [
> +      (pkgs.writeTextFile {
> +        name = "fallback-icon-theme";

```suggestion
        name = "fallback-cursor-theme";
```
