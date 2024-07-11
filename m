From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages.cutensor: 1.7.0 -> 2.0.2.4
Date: Thu, 11 Jul 2024 00:00:42 +0000
Message-ID: <324674.rc1673218733@nixpkgs.nixlore.dev>
In-Reply-To: <324674.patch.0b108d35d1a0@nixpkgs.nixlore.dev>
References: <324674@nixpkgs.nixlore.dev> <324674.patch.0b108d35d1a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324674#discussion_r1673218733
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cutensor/extension.nix b/pkgs/development/cuda-modules/cutensor/extension.nix
> @@ -96,11 +97,14 @@ let
> [...]
>      (attrsets.attrByPath [
>        pname
>        redistArch
> -    ] null feature) != null;
> +    ] null feature) != null
> +
> +    # NOTE: This is an ad hoc hack; manifest schemas do not support version constraints yet
> +    && !(lib.versionOlder cudaVersion "11.0" && lib.versionAtLeast redistrib.${pname}.version "2.0.2");

@ConnorBaker I don't suppose it's worth the effort trying to accommodate this generically until after we've refactored cuda to have only one evalModules call
