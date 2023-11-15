From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildNpmPackages: add missing deependencies
Date: Wed, 15 Nov 2023 18:10:37 +0000
Message-ID: <267489.rc1394585765@nixpkgs.nixlore.dev>
In-Reply-To: <267489.rc1393005834@nixpkgs.nixlore.dev>
References: <267489@nixpkgs.nixlore.dev> <267489.rc1393005834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267489#discussion_r1394585765
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/default.nix b/pkgs/build-support/node/build-npm-package/default.nix
> @@ -55,7 +62,9 @@ in
>  stdenv.mkDerivation (args // {
>    inherit npmDeps npmBuildScript;
>  
> -  nativeBuildInputs = nativeBuildInputs ++ [ nodejs npmConfigHook npmBuildHook npmInstallHook ];
> +  nativeBuildInputs = nativeBuildInputs
> +    ++ [ nodejs npmConfigHook npmBuildHook npmInstallHook ]
> +    ++ lib.optionals stdenv.isDarwin [ cctools python3 ];

Oops, that was a mistake. I fixed it to make it non-conditional.
