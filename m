From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 1.123.0 -> 1.124.2
Date: Sat, 18 Jan 2025 01:33:25 +0000
Message-ID: <371942.rc1920922702@nixpkgs.nixlore.dev>
In-Reply-To: <371942.patch.b96bce059834@nixpkgs.nixlore.dev>
References: <371942@nixpkgs.nixlore.dev> <371942.patch.b96bce059834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371942#discussion_r1920922702
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -181,7 +180,20 @@ buildNpmPackage' {
> [...]
> +  '';
> +
>    preBuild = ''
> +    unset SHARP_IGNORE_GLOBAL_LIBVIPS
> +    export SHARP_FORCE_GLOBAL_LIBVIPS=1
> +
> +    rm -r node_modules/node-addon-api
> +    rm -r node_modules/**/node-addon-api

@vale981 That's not an issue since I remove all old versions of node-addon-api here.
