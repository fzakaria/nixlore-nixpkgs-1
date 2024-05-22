From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckstation: 0.1-6292 -> 0.1-6658
Date: Wed, 22 May 2024 21:14:38 +0000
Message-ID: <309064.rc1610657755@nixpkgs.nixlore.dev>
In-Reply-To: <309064.patch.9b1c6681273b@nixpkgs.nixlore.dev>
References: <309064@nixpkgs.nixlore.dev> <309064.patch.9b1c6681273b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309064#discussion_r1610657755
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duckstation/package.nix b/pkgs/by-name/du/duckstation/package.nix
> @@ -95,12 +102,9 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -        vulkan-loader
> -      ] ++ cubeb.passthru.backendLibs);
> -    in [
> -      "--prefix LD_LIBRARY_PATH : ${libPath}"
> -    ];
> +      libPath = lib.makeLibraryPath ([ vulkan-loader ] ++ cubeb.passthru.backendLibs);
> +    in
> +    [ "--prefix LD_LIBRARY_PATH : ${libPath}" ];

I see no reason for this change as well.
