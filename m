From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrpc: 3.4.0 -> 3.5.0; add systemd user service
Date: Mon, 28 Oct 2024 22:21:03 +0000
Message-ID: <351774.rc1819845971@nixpkgs.nixlore.dev>
In-Reply-To: <351774.rc1818459461@nixpkgs.nixlore.dev>
References: <351774@nixpkgs.nixlore.dev> <351774.rc1818459461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351774#discussion_r1819845971
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arrpc/package.nix b/pkgs/by-name/ar/arrpc/package.nix
> @@ -1,31 +1,39 @@
> [...]
> +  npmDepsHash = "sha256-lw6pngFC2Pnk+I8818TOTwN4r+8IsjvdMYIyTsTi49g=";
>  
>    dontNpmBuild = true;
>  
> +  postInstall = ''
> +    mkdir -p $out/share/systemd/user
> +    substitute ${./arrpc.service} $out/share/systemd/user/arrpc.service \
> +      --subst-var-by arrpc $out/bin/arrpc

The example you've provided is for vendoring a service provided by upstream - not for shipping our own, though I can't exactly see an issue with it...

I am in favor of having it as an user service, since that's already what the [home-manager module does](https://github.com/nix-community/home-manager/blob/master/modules/services/arrpc.nix)
