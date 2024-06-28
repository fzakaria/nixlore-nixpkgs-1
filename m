From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] artalk: add completion scripts
Date: Fri, 28 Jun 2024 06:37:27 +0000
Message-ID: <315892.rc1658227970@nixpkgs.nixlore.dev>
In-Reply-To: <315892.patch.3bba86ca6b25@nixpkgs.nixlore.dev>
References: <315892@nixpkgs.nixlore.dev> <315892.patch.3bba86ca6b25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315892#discussion_r1658227970
X-GitHub-Login: drupol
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
> +      ln -s $out/bin/Artalk $out/bin/artalk

Doing this will add 2 binary in the output BIN path. Is it really what you're looking for? Basically, you're not only renaming, but merely adding a new bin in its path.
