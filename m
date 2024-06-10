From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sddm-sugar-dark: init at 1.2
Date: Mon, 10 Jun 2024 14:13:52 +0000
Message-ID: <298921.rc1633327813@nixpkgs.nixlore.dev>
In-Reply-To: <298921.patch.67c47db0eefa@nixpkgs.nixlore.dev>
References: <298921@nixpkgs.nixlore.dev> <298921.patch.67c47db0eefa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298921#discussion_r1633327813
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/sddm-sugar-dark/default.nix b/pkgs/data/themes/sddm-sugar-dark/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    let
> +      configFile = iniFormat.generate "" { General = themeConfig; };
> +    in
> +    ''
> +      mkdir -p ${basePath}
> +      cp -r $src/* ${basePath}
> +    '' + lib.optionalString (themeConfig != null) ''
> +      ln -sf ${configFile} ${basePath}/"theme.conf.user"

```suggestion
      mkdir -p $out/share/sddm/themes/sugar-dark
      cp -r $src/* $out/share/sddm/themes/sugar-dark
    '' + lib.optionalString (themeConfig != null) ''
      ln -sf ${configFile} $out/share/sddm/themes/sugar-dark/theme.conf.user"
```
