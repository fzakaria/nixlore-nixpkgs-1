From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: use lld on pkgsStatic aarch64
Date: Fri, 05 Jan 2024 18:48:10 +0000
Message-ID: <278798.rc1443258622@nixpkgs.nixlore.dev>
In-Reply-To: <278798.patch.92dba4f41c20@nixpkgs.nixlore.dev>
References: <278798@nixpkgs.nixlore.dev> <278798.patch.92dba4f41c20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278798#discussion_r1443258622
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/lib/default.nix b/pkgs/build-support/rust/lib/default.nix
> @@ -12,17 +12,25 @@ rec {
>    # hostPlatform-targeted compiler -- for example, `-m64` being
>    # passed on a build=x86_64/host=aarch64 compilation.
>    envVars = let
> +
> +    isAarch64Static = platform: platform.isAarch64 && platform.isMusl && platform.isStatic;

It's _probably_ not musl-specific, right?  The issue is just static libraries not having dependency information, as I understand it.  But we wouldn't want to link with lld on Darwin, so maybe

```suggestion
    shouldUseLLD = platform: platform.isAarch64 && platform.isStatic && !platform.isDarwin;
```

I also think we need some explanation of why we're using lld, I guess with a link to the issue.
