From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] newsraft: 0.29 -> 0.30
Date: Sat, 03 May 2025 23:08:56 +0000
Message-ID: <404011.rc2072481380@nixpkgs.nixlore.dev>
In-Reply-To: <404011.rc2072473870@nixpkgs.nixlore.dev>
References: <404011@nixpkgs.nixlore.dev> <404011.rc2072473870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404011#discussion_r2072481380
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/newsraft/package.nix b/pkgs/by-name/ne/newsraft/package.nix
> @@ -31,11 +30,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    yajl
>    ];
>  
>    makeFlags = [ "PREFIX=$(out)" ];
>  
> +  postInstall = ''
> +    install -Dm444 doc/newsraft.desktop -t $out/share/applications
> +  '';

I believe FreeBSD and WSL2 can both make use of `.desktop` files, so this should be fine.
