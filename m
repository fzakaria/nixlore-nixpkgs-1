From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.gx-nvim: init at 2025-01-07
Date: Fri, 10 Jan 2025 09:45:18 +0000
Message-ID: <372609.rc1910100281@nixpkgs.nixlore.dev>
In-Reply-To: <372609.patch.7ef83af8e445@nixpkgs.nixlore.dev>
References: <372609@nixpkgs.nixlore.dev> <372609.patch.7ef83af8e445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372609#discussion_r1910100281
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1168,6 +1169,16 @@ in
> [...]
>    };
>  
> +  gx-nvim = super.gx-nvim.overrideAttrs {
> +    patches = [ ./patches/gx-nvim/fix-paths.patch ];
> +
> +    postPatch = ''
> +      substituteInPlace lua/gx/init.lua --replace-fail '@xdg-open@' ${xdg-utils}/bin/xdg-open
> +    '';

```suggestion
    patches = [
      (substituteAll {
        src = ./patches/gx-nvim/fix-paths.patch;
        inherit xdg-utils;
      })
     ];

    postPatch = ''
      substituteInPlace lua/gx/init.lua --replace-fail '@xdg-open@' ${xdg-utils}/bin/xdg-open
    '';
```
