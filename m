From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.relaxBuildSystemRequiresHook: init
Date: Mon, 09 Sep 2024 06:35:04 +0000
Message-ID: <331315.rc1749643581@nixpkgs.nixlore.dev>
In-Reply-To: <331315.patch.0367f20f4831@nixpkgs.nixlore.dev>
References: <331315@nixpkgs.nixlore.dev> <331315.patch.0367f20f4831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331315#discussion_r1749643581
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1376,8 +1377,53 @@ work with any of the [existing hooks](#setup-hooks).
>  
>  The `pythonRelaxDepsHook` has no effect on build time dependencies, such as
>  those specified in `build-system`. If a package requires incompatible build
> -time dependencies, they should be removed in `postPatch` through
> -`substituteInPlace` or similar.
> +time dependencies, consider using `relaxBuildSystem` or `removeBuildSystem`.

The `Deps` suffix missing is confusing IMO, how about naming these attributes:

```suggestion
time dependencies, consider using `pythonRelaxBuildDeps` or `pythonRemoveBuildDeps`.
```
