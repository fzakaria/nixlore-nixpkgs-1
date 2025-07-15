From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixfmt[-rfc-style]: unstable -> 1.0.0
Date: Tue, 15 Jul 2025 19:59:37 +0000
Message-ID: <425068.rc2208537289@nixpkgs.nixlore.dev>
In-Reply-To: <425068.rc2205316498@nixpkgs.nixlore.dev>
References: <425068@nixpkgs.nixlore.dev> <425068.rc2205316498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425068#discussion_r2208537289
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/regenerate-hackage-packages.sh b/maintainers/scripts/haskell/regenerate-hackage-packages.sh
> @@ -1,5 +1,5 @@
>  #! /usr/bin/env nix-shell
> -#! nix-shell -i bash -p coreutils haskellPackages.cabal2nix-unstable git nixfmt-rfc-style -I nixpkgs=.
> +#! nix-shell -i bash -p coreutils haskellPackages.cabal2nix-unstable git nixfmt -I nixpkgs=.

Turns out `-I nixpkgs=.` also isn't great because it requires running the script from the root. Since that's independent of this discussion, I opened an issue with a proposal to improve that here: https://github.com/NixOS/nixpkgs/issues/425551

For this problem here, what we can do to make it easy to get the CI version of Nixpkgs is something like this in `all-packages.nix`:

```nix
  _ci = import ../../ci {};
```

This then allows using e.g. `-p foo _ci.pkgs.bar` to get `foo` from HEAD but `bar` from the pinned CI version. If that's a solution that would be appreciated here, I can do it.

Edit: Upon refreshing I'm seeing the two new comments. I agree that assuming things are available seems like a fine solution too, I'd go for that alternatively.
