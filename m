From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: fix dotnet executables in darwin sandbox
Date: Thu, 22 Feb 2024 21:19:05 +0000
Message-ID: <290684.rc1499948444@nixpkgs.nixlore.dev>
In-Reply-To: <290684@nixpkgs.nixlore.dev>
References: <290684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290684#discussion_r1499948444
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/sign-apphost.nix b/pkgs/development/compilers/dotnet/sign-apphost.nix
> @@ -0,0 +1,10 @@
> [...]
> +, callPackage
> +}:
> +let
> +  sigtool = callPackage ./sigtool.nix {};
> +
> +in substituteAll {
> +  src = ./sign-apphost.proj;
> +  codesign = "${sigtool}/bin/codesign";

If `sigtool` doesn’t do what you need without patches, and you’re having to patch Sdk.target anyway, could you use rcodesign instead? It’s more featureful than sigtool, but the CLI is different.
