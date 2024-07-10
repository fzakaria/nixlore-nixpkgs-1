From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] artalk: add completion scripts
Date: Wed, 10 Jul 2024 14:22:13 +0000
Message-ID: <315892.rc1672378973@nixpkgs.nixlore.dev>
In-Reply-To: <315892.patch.3bba86ca6b25@nixpkgs.nixlore.dev>
References: <315892@nixpkgs.nixlore.dev> <315892.patch.3bba86ca6b25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315892#discussion_r1672378973
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/artalk/package.nix b/pkgs/by-name/ar/artalk/package.nix
> @@ -31,20 +33,35 @@ buildGoModule rec {
> [...]
>    preBuild = ''
>      tar -xzf ${web}
>      cp -r ./artalk_ui/* ./public
>    '';
>  
> +  postInstall =
> +    ''
> +      mv $out/bin/Artalk $out/bin/artalk

```suggestion
      # work around case insensitive file systems
      mv $out/bin/Artalk $out/bin/artalk.tmp
      mv $out/bin/artalk.tmp $out/bin/artalk
```
