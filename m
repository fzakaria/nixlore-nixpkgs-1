From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: improvements and overrideSDK rewrite
Date: Mon, 25 Mar 2024 19:49:02 +0000
Message-ID: <287609.rc1538151384@nixpkgs.nixlore.dev>
In-Reply-To: <287609.rc1538063660@nixpkgs.nixlore.dev>
References: <287609@nixpkgs.nixlore.dev> <287609.rc1538063660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287609#discussion_r1538151384
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/override-sdk.nix b/pkgs/stdenv/darwin/override-sdk.nix
> @@ -0,0 +1,412 @@
> [...]
> +  getPackageMapping =
> +    baseMapping: input:
> +    let
> +      dependencies = lib.pipe input [
> +        getPropagatedDependencies
> +        (lib.toposort (x: y: lib.any (z: x.key == z) y.deps))
> +        (lib.getAttr "result")
> +        lib.reverseList

I don’t think that will work. `toposort` is doing a DFS using the comparison function to define which nodes are adjacent to the current node. I’d need to change `getPropagatedDependencies` to return a mapping of dependency to parents, which doesn’t seem worth doing just to avoid a `reverseList`.
