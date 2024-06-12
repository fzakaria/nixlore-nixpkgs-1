From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aseprite: 1.3.6 -> 1.3.7
Date: Wed, 12 Jun 2024 22:54:39 +0000
Message-ID: <317258.c2164027010@nixpkgs.nixlore.dev>
In-Reply-To: <317258@nixpkgs.nixlore.dev>
References: <317258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317258#issuecomment-2164027010
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggestions:
- use nixfmt formatter (named `nixfmt-rfc-style` in unstable): `nixfmt` is usually a separate commit.
- move package to `pkgs/by-name/as/aseprite/package.nix` (requires removing reference from `pkgs/top-level/all-packages.nix`)
- order items in derivation attrs by phases order (https://nixos.org/manual/nixpkgs/stable/#sec-stdenv-phases), patch phase comes before build phase, for example. It's the execution order.
- remove nested lib in meta
- squash commits (but nixfmt)
- The title of PR and commit message should be: `aseprite: 1.3.6 -> 1.3.7`, the details you can include in the body of commit message.
- My preference is to order package arguments by alphabetical order, there isn't consensus on this. I prefer alphabetical order because it is objective, everyone understands this.
