From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: deprecate pythonForBuild, replace with pythonOnBuildForHost
Date: Mon, 06 Nov 2023 02:28:13 +0000
Message-ID: <265764.rc1382726944@nixpkgs.nixlore.dev>
In-Reply-To: <265764.patch.f0011fd103af@nixpkgs.nixlore.dev>
References: <265764@nixpkgs.nixlore.dev> <265764.patch.f0011fd103af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265764#discussion_r1382726944
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/passthrufun.nix b/pkgs/development/interpreters/python/passthrufun.nix
> @@ -91,9 +91,9 @@ in rec {
>      pythonAtLeast = lib.versionAtLeast pythonVersion;
>      pythonOlder = lib.versionOlder pythonVersion;
>      inherit hasDistutilsCxxPatch;
> -    # TODO: deprecate
> -    # Not done immediately because its likely used outside Nixpkgs.
> -    pythonForBuild = pythonOnBuildForHost_overridden;
> +    pythonForBuild =
> +      lib.warn "pythonForBuild is deprecated; please use pythonOnBuildForHost instead"

```suggestion
      lib.warnIf (lib.isInOldestRelease 2311) "`pythonForBuild` (from `python*`) has been renamed to `pythonOnBuildForHost`."
```

Same format I used for the `overrideScope'` deprecation in `makeScope`
