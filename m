From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-call: add dist to output
Date: Fri, 10 Jan 2025 19:34:06 +0000
Message-ID: <363896.rc1911097570@nixpkgs.nixlore.dev>
In-Reply-To: <363896.rc1911038194@nixpkgs.nixlore.dev>
References: <363896@nixpkgs.nixlore.dev> <363896.rc1911038194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363896#discussion_r1911097570
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/element-call/package.nix b/pkgs/by-name/el/element-call/package.nix
> @@ -37,10 +37,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      nodejs
>    ];
>  
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir $out
> +    cp -r dist $out

The advantage is that you can directly setup `root = pkgs.element-call` in a reverse proxy (I tried with Nginx)
