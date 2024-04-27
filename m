From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: propagate setSourceRoot
Date: Sat, 27 Apr 2024 15:52:18 +0000
Message-ID: <303217.rc1581850433@nixpkgs.nixlore.dev>
In-Reply-To: <303217.patch.e6adf1505c54@nixpkgs.nixlore.dev>
References: <303217@nixpkgs.nixlore.dev> <303217.patch.e6adf1505c54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303217#discussion_r1581850433
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -84,6 +84,7 @@ let
>      preBuild = args.preBuild or "";
>      postBuild = args.modPostBuild or "";
>      sourceRoot = args.sourceRoot or "";
> +    ${if args?setSourceRoot then "setSourceRoot" else null} = args.setSourceRoot;

[`pkgs/stdenv/generic/setup.sh`](https://github.com/NixOS/nixpkgs/blob/3af282374194ad97fd9642e7245f6264631282a2/pkgs/stdenv/generic/setup.sh#L1138) behaves the same when `setSourceRoot` is `""`, `null`, or does not exist.

Considering that
- [Fixed-point arguments](https://nixos.org/manual/nixpkgs/stable/#mkderivation-recursive-attributes), a potential way to fix `overrideAttrs` for Go packages, requires an attribute to exist, and
- `""` is more `overrideAttrs`-friendly than `null` for strings containing build commands,

it would  be better make `setSourceRoot` default to `""` if not set.

```suggestion
    setSourceRoot = args.setSourceRoot or "";
```

The down side is that it changes the derivation hash and triggers a mass rebuild, and this PR will need to re-target to `staging`. This can be done smoothly by rebasing the feature branch onto the `git merge-base` of `master` and `staging` upstream branches.
