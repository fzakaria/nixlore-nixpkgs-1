From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xar: 1.6.1 -> 498
Date: Sun, 11 Aug 2024 09:58:42 +0000
Message-ID: <329721.rc1712952278@nixpkgs.nixlore.dev>
In-Reply-To: <329721.patch.5eee6cf40ad4@nixpkgs.nixlore.dev>
References: <329721@nixpkgs.nixlore.dev> <329721.patch.5eee6cf40ad4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329721#discussion_r1712952278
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

This means we’re always testing the `xar` produced for the `buildPlatform` rather than the `hostPlatform`, right? So we compile everything twice and don’t actually test the main thing we’re building? Feels a bit iffy to me.
