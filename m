From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Wed, 08 Jan 2025 23:27:47 +0000
Message-ID: <303849.rc1907974559@nixpkgs.nixlore.dev>
In-Reply-To: <303849.patch.2acca93befe5@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev> <303849.patch.2acca93befe5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#discussion_r1907974559
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/top-level/stage.nix b/pkgs/test/top-level/stage.nix
> @@ -0,0 +1,116 @@
> [...]
> +  isNoop =
> +    parent: child:
> +    discardEvaluationErrors (
> +      (lib.getAttrFromPath parent pkgs).stdenv == (lib.getAttrFromPath parent pkgs).${child}.stdenv
> +    );
> +
> +  allMuslExamples = builtins.attrNames (
> +    lib.filterAttrs (_: { config, ... }: lib.hasSuffix "-musl" config) lib.systems.examples

```suggestion
    lib.filterAttrs (_: system: lib.hasSuffix "-musl" system.config) lib.systems.examples
```
