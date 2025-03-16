From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] build-support/go: support `finalAttrs` through `lib.extendMkDerivation`
Date: Sun, 16 Mar 2025 15:14:46 +0000
Message-ID: <390220.rc1997640982@nixpkgs.nixlore.dev>
In-Reply-To: <390220.patch.fa65f09a8fc4@nixpkgs.nixlore.dev>
References: <390220@nixpkgs.nixlore.dev> <390220.patch.fa65f09a8fc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390220#discussion_r1997640982
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -10,322 +16,375 @@ lib.extendMkDerivation {
> [...]
> +
> +      inherit enableParallelBuilding;
> +
> +      # If not set to an explicit value, set the buildid empty for reproducibility.
> +      ldflags = ldflags ++ lib.optional (!lib.any (lib.hasPrefix "-buildid=") ldflags) "-buildid=";
> +
> +      configurePhase =
> +        args.configurePhase or (

For a future PR: I suspect that this pattern of `args.somethingPhase or ... default ...` is no longer needed with the `extendMkDerivation`, but I haven't proven it out yet.
