From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages.autoAddX: Deprecate
Date: Wed, 10 Apr 2024 15:17:52 +0000
Message-ID: <300321.rc1559645059@nixpkgs.nixlore.dev>
In-Reply-To: <300321.rc1559206230@nixpkgs.nixlore.dev>
References: <300321@nixpkgs.nixlore.dev> <300321.rc1559206230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300321#discussion_r1559645059
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/aliases.nix b/pkgs/development/cuda-modules/aliases.nix
> @@ -1,4 +1,20 @@
>  # Packges which have been deprecated or removed from cudaPackages
> -final: prev: {
> +final: prev:
> +let
> +  mkDeprecation =
> +    oldName: newName: newPkg:
> +    final.lib.warn "cudaPackages.${oldName} is deprecated, use ${newName} instead" newPkg;

Sure, sounds good with me
