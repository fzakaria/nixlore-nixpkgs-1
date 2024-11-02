From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] composefs: 1.0.6 -> 1.0.7
Date: Sat, 02 Nov 2024 15:15:53 +0000
Message-ID: <352913.rc1826586367@nixpkgs.nixlore.dev>
In-Reply-To: <352913.patch.19e7f777db7d@nixpkgs.nixlore.dev>
References: <352913@nixpkgs.nixlore.dev> <352913.patch.19e7f777db7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352913#discussion_r1826586367
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/composefs/package.nix b/pkgs/by-name/co/composefs/package.nix
> @@ -35,7 +35,12 @@ stdenv.mkDerivation (finalAttrs: {
>    strictDeps = true;
>    outputs = [ "out" "lib" "dev" ];
>  
> -  postPatch = lib.optionalString installExperimentalTools ''
> +  postPatch =
> +    ''
> +      substituteInPlace libcomposefs/meson.build \
> +        --replace-fail "both_libraries" "library"

Turns out that `both_libraries` results in double the disk usage for the normal build (both static and shared libraries get compiled) as well as break static builds since it insists on building the shared library. So we disable it on our side.
