From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] racket: refactor and add features, 8.14 -> 8.15, mark Darwin as `badPlatforms`
Date: Thu, 09 Jan 2025 01:02:03 +0000
Message-ID: <365194.c2578986148@nixpkgs.nixlore.dev>
In-Reply-To: <365194@nixpkgs.nixlore.dev>
References: <365194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365194#issuecomment-2578986148
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven't reviewed this PR in detail, but I wrote in [#209660 (comment)](https://github.com/NixOS/nixpkgs/issues/209660#issuecomment-1621942022) about how we handle this in Guix.

Thanks for directing me to the discussion. I do replace the `LD_LIBRARY_PATH` wrapper with `config.rktd` entries so that it finds the "necessary" foreign libraries cleanly. However, due to how Nix works and what it favors, it is neither very feasible nor expected that Racket just takes the library paths from the global environment. On the other hand, to facilitate things in a Nix shell, we can make use of the [setup hook](https://nixos.org/manual/nixpkgs/unstable/#ssec-setup-hooks) mechanism as Guile [does](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/guile/setup-hook-3.0.sh). I decide to leave them to a further PR, where Racket packages would get built with Nix.
