From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libspatialindex: fix on Darwin
Date: Thu, 16 Jan 2025 22:20:59 +0000
Message-ID: <374177.rc1919314406@nixpkgs.nixlore.dev>
In-Reply-To: <374177.patch.17c76b0312a9@nixpkgs.nixlore.dev>
References: <374177@nixpkgs.nixlore.dev> <374177.patch.17c76b0312a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374177#discussion_r1919314406
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libspatialindex/package.nix b/pkgs/by-name/li/libspatialindex/package.nix
> @@ -17,11 +17,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  ];
> +
>    postPatch = ''
>      patchShebangs test/
>    '';
>  
> -  nativeBuildInputs = [ cmake ] ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
> +  nativeBuildInputs = [ cmake ];

`fixDarwinDylibNames` can also be removed from the args at the top of the file.
