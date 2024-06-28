From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] artalk: add completion scripts
Date: Fri, 28 Jun 2024 06:52:08 +0000
Message-ID: <315892.rc1658242133@nixpkgs.nixlore.dev>
In-Reply-To: <315892.rc1658227970@nixpkgs.nixlore.dev>
References: <315892@nixpkgs.nixlore.dev> <315892.rc1658227970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315892#discussion_r1658242133
X-GitHub-Login: Moraxyc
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

finally I choose `mv`.
with `lib.getExe` and `meta.mainProgram`, I believe this is compatible enough.
