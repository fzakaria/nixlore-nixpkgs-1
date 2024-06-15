From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openresty: 1.21.4.3 -> 1.25.3.1
Date: Sat, 15 Jun 2024 11:12:25 +0000
Message-ID: <280223.rc1641046662@nixpkgs.nixlore.dev>
In-Reply-To: <280223.patch.d4ebb89ef026@nixpkgs.nixlore.dev>
References: <280223@nixpkgs.nixlore.dev> <280223.patch.d4ebb89ef026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280223#discussion_r1641046662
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

Can you provide more context about addition of this line symlinking nginx to openresty, @lblasc?
