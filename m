From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/types.nix: implement getSubOptions for either
Date: Mon, 07 Jul 2025 08:03:26 +0000
Message-ID: <422272.c3043892157@nixpkgs.nixlore.dev>
In-Reply-To: <422272@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272#issuecomment-3043892157
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few thoughts on this PR:

- I could split this up into several separate PRs, since the option documentation fixes don't depend on the `either` change (they just don't affect anything without it)
- Because this change really only affects documentation (and `nixos-option`) maybe it is safe enough to go ahead and do the naive recursion and just fix nixpkgs's recursive types, since any third parties that define their own recursive types will only be affected if they also build documentation (though they would still hit the issue if they use `nixos-option` to inspect any option using their recursive type). I haven't tested to see if this would pick up any more options though, so maybe I should find that out.
- `home-manager` and `nix-darwin` might want to test their own documentation against this PR to see if they have any options that need documentation fixes.
