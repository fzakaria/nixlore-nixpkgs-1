From: "mateusauler" <mateusauler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Insomnium: 0.2.3-a init.
Date: Sat, 06 Apr 2024 15:14:36 +0000
Message-ID: <283701.rc1554626882@nixpkgs.nixlore.dev>
In-Reply-To: <283701.patch.5496ac33a51e@nixpkgs.nixlore.dev>
References: <283701@nixpkgs.nixlore.dev> <283701.patch.5496ac33a51e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283701#discussion_r1554626882
X-GitHub-Login: mateusauler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/insomnium/default.nix b/pkgs/development/web/insomnium/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +      mkdir -p $out/{Applications/${appname}.app,bin}
> +      cp -R . $out/Applications/${appname}.app
> +      makeWrapper $out/Applications/${appname}.app/Contents/MacOS/${appname} $out/bin/${pname}
> +      runHook postInstall
> +    '';
> +  };
> +
> +  linux = pkgs.appimageTools.wrapType1 {

This appimage is of type 2.
```suggestion
  linux = pkgs.appimageTools.wrapType2 {
```
