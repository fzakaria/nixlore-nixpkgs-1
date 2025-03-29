From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginxModules.njs: Fix build, 0.8.7 -> 0.8.9
Date: Sat, 29 Mar 2025 23:07:02 +0000
Message-ID: <387639.rc2020015458@nixpkgs.nixlore.dev>
In-Reply-To: <387639.rc2019993632@nixpkgs.nixlore.dev>
References: <387639@nixpkgs.nixlore.dev> <387639.rc2019993632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387639#discussion_r2020015458
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
> @@ -518,17 +519,19 @@ let self = {
> [...]
>        chmod -R u+rwX,go+rX "$NJS_SOURCE_DIR"
> -      export configureFlags="''${configureFlags/"${src}"/"$NJS_SOURCE_DIR/nginx"}"
> +      export configureFlags="''${configureFlags/"${src}"/"$NJS_SOURCE_DIR/nginx"} --with-ld-opt='-lz'"
>        unset NJS_SOURCE_DIR
>      '';
>  
> -    inputs = [ which ];
> +    inputs = [ which zlib ];

nvm, that was a completely unrelated issue. I think this can be merged now.
