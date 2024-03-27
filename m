From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mousecape: move to by-name/mo
Date: Wed, 27 Mar 2024 16:40:04 +0000
Message-ID: <299537.rc1541469086@nixpkgs.nixlore.dev>
In-Reply-To: <299537.patch.ba1834b908cf@nixpkgs.nixlore.dev>
References: <299537@nixpkgs.nixlore.dev> <299537.patch.ba1834b908cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299537#discussion_r1541469086
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mousecape/package.nix b/pkgs/by-name/mo/mousecape/package.nix
> @@ -1,27 +1,22 @@
> [...]
> -
>    installPhase = ''
>      runHook preInstall
>  
> -    mkdir -p $out/Applications
> -    mv Mousecape.app $out/Applications
> +    mkdir -p $out/Applications/Mousecape.app
> +    cp -R . $out/Applications/Mousecape.app

To make it clearer that `Mousecape.app` is a directory:
```suggestion
    cp -R . $out/Applications/Mousecape.app/
```
