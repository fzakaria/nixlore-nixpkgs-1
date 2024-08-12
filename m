From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xar: 1.6.1 -> 498
Date: Mon, 12 Aug 2024 10:15:04 +0000
Message-ID: <329721.rc1713485016@nixpkgs.nixlore.dev>
In-Reply-To: <329721.rc1712952278@nixpkgs.nixlore.dev>
References: <329721@nixpkgs.nixlore.dev> <329721.rc1712952278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329721#discussion_r1713485016
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xar/package.nix b/pkgs/by-name/xa/xar/package.nix
> @@ -0,0 +1,175 @@
> [...]
> +
> +    smokeTest =
> +      runCommand "xar-tests-smoke-test"
> +        {
> +          inherit src;
> +          depsBuildBuild = [
> +            buildPackages.stdenv.cc
> +            xar

Fair enough. I’d personally lean towards avoiding a false sense of security from testing a version that isn’t actually to be deployed – especially since it results in an additional build of `xar` (albeit one that is likely cached) – but if it’s common for other packages to be doing this kind of thing and we don’t have an ideal solution I certainly won’t block on it.

It would be nice if we could just make the tests native to the host platform but condition them on the availability of a builder for that platform, which is more nuanced than `buildPlatform.canExecute`, but I guess that would be pretty impure.
