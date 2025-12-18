From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwritten style guides should be written
Date: Thu, 18 Dec 2025 08:53:16 +0000
Message-ID: <387072.c3669162480@nixpkgs.nixlore.dev>
In-Reply-To: <387072@nixpkgs.nixlore.dev>
References: <387072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387072#issuecomment-3669162480
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would the git-hooks.nix work?

it's just a Nix wrapper for pre-commit, with a shellHook to install git hooks and a gcrooted config, BUT, unlike Treefmt-nix, it still [doesn't support](https://github.com/cachix/git-hooks.nix/issues/61) flakeless substitution of your own instance of `pkgs`

but, since all formatters are already combined under Treefmt, we can just set up it as a Pre-commit check (`git-hooks.nix` has a preset) and add `pre-commit install` to our shellHook
