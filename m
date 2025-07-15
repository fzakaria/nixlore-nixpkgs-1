From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixfmt[-rfc-style]: unstable -> 1.0.0
Date: Tue, 15 Jul 2025 19:48:53 +0000
Message-ID: <425068.rc2208515743@nixpkgs.nixlore.dev>
In-Reply-To: <425068.rc2205316498@nixpkgs.nixlore.dev>
References: <425068@nixpkgs.nixlore.dev> <425068.rc2205316498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425068#discussion_r2208515743
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/regenerate-hackage-packages.sh b/maintainers/scripts/haskell/regenerate-hackage-packages.sh
> @@ -1,5 +1,5 @@
>  #! /usr/bin/env nix-shell
> -#! nix-shell -i bash -p coreutils haskellPackages.cabal2nix-unstable git nixfmt-rfc-style -I nixpkgs=.
> +#! nix-shell -i bash -p coreutils haskellPackages.cabal2nix-unstable git nixfmt -I nixpkgs=.

If an update script needs to format files in the same way as CI, it should install the formatter that is used by CI.

For some update scripts this may be more important than others, as some may be using "simpler" nix expressions that are less likely to be affected by changes in nixfmt.

Similar to how some update scripts are getting their dependencies from `.` while others are happy to get dependencies from whatever nixpkgs is available on the system NIX_PATH.

I agree it shouldn't really be this PR's responsibility to fix the various update scripts. But if it is going to, my preference would be to have them to get nixfmt from the ci-pinned nixpkgs.

> Just assume `nixfmt` is available on PATH. We do the same for `nix` in general.

I don't think an update script should assume any of its dependencies are already available on the PATH; `nix` itself is an exception, because logically it __must__ be available to run the update script's shebang in the first place. It is also very unlikely that an update script would require a _specific_ version of nix.
