From: "djgoku" <djgoku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "emacs: set `FD_SETSIZE` and `DARWIN_UNLIMITED_SELECT` on darwin"
Date: Sat, 22 Mar 2025 23:19:23 +0000
Message-ID: <391475.c2745910978@nixpkgs.nixlore.dev>
In-Reply-To: <391475@nixpkgs.nixlore.dev>
References: <391475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391475#issuecomment-2745910978
X-GitHub-Login: djgoku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Let's merge this revert because
> 
> - #391407 turns out to be controversial (even though no issue caused by it has shown)
> 
> - applying #391407 in a user config is easier than reverting it.

I ended up with the below flake to implement what I need. Also the max amount of process I could create with this was less than 5k (for reference).

@jian-lin thanks again for all the help and sorry I caused you some extra work.

flake.nix
```

{
  inputs = {
    flake-utils.url = "github:numtide/flake-utils";
    emacs-overlay.url = "github:nix-community/emacs-overlay";
    nixpkgs.follows = "emacs-overlay/nixpkgs";
  };

  outputs = { self, flake-utils, emacs-overlay, nixpkgs }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
          overlays = [ emacs-overlay.overlay ];
        };
      in rec {
        packages.default = (pkgs.emacs-git-pgtk.override { }).overrideAttrs (old: rec {
          NIX_CFLAGS_COMPILE = (old.env.NIX_CFLAGS_COMPILE or "")
            + pkgs.lib.optionalString pkgs.stdenv.hostPlatform.isDarwin
            " -DFD_SETSIZE=10000 -DDARWIN_UNLIMITED_SELECT";
        });
      }
    );
}
```
