From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] macOS support for NixOS tests
Date: Fri, 16 Feb 2024 22:41:53 +0000
Message-ID: <282401.rc1493048434@nixpkgs.nixlore.dev>
In-Reply-To: <282401.patch.724e0212b560@nixpkgs.nixlore.dev>
References: <282401@nixpkgs.nixlore.dev> <282401.patch.724e0212b560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282401#discussion_r1493048434
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -185,10 +185,25 @@ let
> [...]
> +    # instead of localSystem.
>      pkgsCross = lib.mapAttrs (n: crossSystem:
>                                nixpkgsFun { inherit crossSystem; })
>                                lib.systems.examples;
>  
> +    # This maps each entry in lib.systems.examples to its own package set where
> +    # packages are built and run on that system.  For example,
> +    # pkgsNative.x86_64-linux.hello will refer to the "hello" package bult for

```suggestion
    # pkgsNative.x86_64-linux.hello will refer to the "hello" package built for
```
