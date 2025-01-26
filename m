From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: fix some substituteAll / replace with replaceVars
Date: Sun, 26 Jan 2025 16:14:53 +0000
Message-ID: <376792.rc1929811142@nixpkgs.nixlore.dev>
In-Reply-To: <376792.patch.1c6126f70919@nixpkgs.nixlore.dev>
References: <376792@nixpkgs.nixlore.dev> <376792.patch.1c6126f70919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376792#discussion_r1929811142
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
> @@ -255,7 +250,13 @@ stdenv.mkDerivation {
> [...]
> -  inherit postPatch;
> +  postPatch =
> +    ''
> +      substituteInPlace src/http/ngx_http_core_module.c \
> +        --replace-fail '@nixStoreDir@' "$NIX_STORE" \
> +        --replace-fail '@nixStoreDirLen@' "''${#NIX_STORE}"
> +    ''
> +    + postPatch;

This doesn't work, yet, as told via nixpkgs-review: `openresty` calls into `nginx/generic.nix` and changes the paths around.
