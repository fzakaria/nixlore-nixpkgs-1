From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMavenPackage: Add `overrideMavenAttrs` function and `buildOffline` documentation
Date: Sat, 23 Nov 2024 13:27:28 +0000
Message-ID: <313152.rc1855194677@nixpkgs.nixlore.dev>
In-Reply-To: <313152.rc1614517307@nixpkgs.nixlore.dev>
References: <313152@nixpkgs.nixlore.dev> <313152.rc1614517307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313152#discussion_r1855194677
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/apache-maven/default.nix b/pkgs/development/tools/build-managers/apache-maven/default.nix
> @@ -35,9 +35,28 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> -    maven = finalAttrs.finalPackage;
> -  };
> +  passthru =
> +    let
> +      makeOverridableMavenPackage = f: origArgs:
> +        let
> +          ff = f origArgs;
> +          overrideWith = newArgs: origArgs // (if lib.isFunction newArgs then newArgs origArgs else newArgs);

Done
