From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] composefs: 1.0.6 -> 1.0.7
Date: Sun, 10 Nov 2024 14:04:29 +0000
Message-ID: <352913.rc1835703973@nixpkgs.nixlore.dev>
In-Reply-To: <352913.rc1826586367@nixpkgs.nixlore.dev>
References: <352913@nixpkgs.nixlore.dev> <352913.rc1826586367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352913#discussion_r1835703973
X-GitHub-Login: symphorien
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

can you put this useful observation in a comment in the code?
