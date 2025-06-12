From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add haskell team to the `teams` of hackage-packages
Date: Thu, 12 Jun 2025 17:13:24 +0000
Message-ID: <416197.c2967625329@nixpkgs.nixlore.dev>
In-Reply-To: <416197@nixpkgs.nixlore.dev>
References: <416197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416197#issuecomment-2967625329
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> because it doesn't have maintainers/teams attribute.

That's not correct. grep for `lib.maintainers` in that file and you will see plenty of mentions. The maintainers are managed in `pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml` and then automatically put in `hackage-packages.nix` when it's generated.

The packages you see listed are indeed unmaintained. The distinction is important to us, because we use it to track whether merges from the `haskell-updates` branch are blocked or not, for instance. See https://github.com/cdepillabout/nix-haskell-updates-status, where the maintained/unmaintained status is used.

Just making the haskell-team a maintainer of all those packages automatically would break these workflows. Also, on a general note, it's not reasonable to expect the ecosystem team to be actually *maintaining* all those packages.

TLDR: `hasNoMaintainers` prints a lot, but that doesn't mean it's noise.
