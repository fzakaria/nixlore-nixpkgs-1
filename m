From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openresty: 1.21.4.3 -> 1.25.3.1
Date: Mon, 17 Jun 2024 06:39:11 +0000
Message-ID: <280223.rc1642255120@nixpkgs.nixlore.dev>
In-Reply-To: <280223.rc1641046662@nixpkgs.nixlore.dev>
References: <280223@nixpkgs.nixlore.dev> <280223.rc1641046662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280223#discussion_r1642255120
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/openresty/default.nix b/pkgs/servers/http/openresty/default.nix
> @@ -40,7 +40,8 @@ callPackage ../nginx/generic.nix args rec {
>    configureFlags = [ "--with-http_postgres_module" ];
>  
>    postInstall = ''
> -    ln -s $out/luajit/bin/luajit-2.1.0-beta3 $out/bin/luajit-openresty
> +    ln -s $out/luajit/bin/luajit-2.1.ROLLING $out/bin/luajit-openresty
> +    ln -sf $out/nginx/bin/nginx $out/bin/openresty

Thanks for the context, @lblasc, and thanks for chiming in and investigating, @kalekseev, much appreciated!
