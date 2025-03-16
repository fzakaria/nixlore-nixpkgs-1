From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] build-support/go: support `finalAttrs` through `lib.extendMkDerivation`
Date: Sun, 16 Mar 2025 15:16:27 +0000
Message-ID: <390220.rc1997641380@nixpkgs.nixlore.dev>
In-Reply-To: <390220.patch.fa65f09a8fc4@nixpkgs.nixlore.dev>
References: <390220@nixpkgs.nixlore.dev> <390220.patch.fa65f09a8fc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390220#discussion_r1997641380
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -10,322 +16,375 @@ lib.extendMkDerivation {
> [...]
> +                IFS=' ' read -r -a excludedArr <<<$excludedPackages
> +                printf -v excludedAlternates '%s\\|' "''${excludedArr[@]}"
> +                excludedAlternates=''${excludedAlternates%\\|} # drop final \| added by printf
> +                exclude+='\|'"$excludedAlternates"
> +              fi
> +              exclude+='\)'
> +
> +              buildGoDir() {

For a future PR: I suspect that all of this can be a hook that the build helper injects.
