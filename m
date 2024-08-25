From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xar: 1.6.1 -> 498
Date: Sun, 25 Aug 2024 12:44:49 +0000
Message-ID: <329721.rc1730329266@nixpkgs.nixlore.dev>
In-Reply-To: <329721.rc1712952278@nixpkgs.nixlore.dev>
References: <329721@nixpkgs.nixlore.dev> <329721.rc1712952278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329721#discussion_r1730329266
X-GitHub-Login: tie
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

Since this conversation, I’ve seen a handful of packages that define tests under `optionalAttrs` so I went with your suggestion and wrapped the tests under `canExecute` for `finalAttrs.finalPackage`.
