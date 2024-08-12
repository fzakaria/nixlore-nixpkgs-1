From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xar: 1.6.1 -> 498
Date: Mon, 12 Aug 2024 08:59:59 +0000
Message-ID: <329721.rc1713394212@nixpkgs.nixlore.dev>
In-Reply-To: <329721.rc1712952278@nixpkgs.nixlore.dev>
References: <329721@nixpkgs.nixlore.dev> <329721.rc1712952278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329721#discussion_r1713394212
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

To be fair, this is how `testers.testVersion` behaves as well since it uses `nativeBuildInputs` and idiomatic usage is to pass the package fixed point from `callPackage` arguments (so it’s spliced).

This seems like a reasonable compromise between using an emulator for tests and not running the tests at all (or failing to do so because we can’t execute the program built for a different platform). Alternatively, we can define tests under `optionalAttrs (buildPlatform.canExecute hostPlatform)`, but I haven’t seen this done in any package.

We can’t run _all_ `xar` tests in Nix sandbox anyway (e.g. on Linux, ACL/EAs syscalls are filtered with seccomp), hence we expose `tests.manualTest` with `xar` built for the host platform.
