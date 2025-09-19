From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow customizing fetchurl hashedMirrors
Date: Fri, 19 Sep 2025 10:20:55 +0000
Message-ID: <409010.c3311608985@nixpkgs.nixlore.dev>
In-Reply-To: <409010@nixpkgs.nixlore.dev>
References: <409010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409010#issuecomment-3311608985
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron 

> I'm loathe to merge this since it's my belief that https://github.com/NixOS/nixpkgs/pull/410186 allows your usecases to complete without this complication of the mirror system.

Actually, it's not possible to use `rewriteURL` for `hashedMirrors`; the only way to override them right now is with an impure environment variable, which doesn't play well with multi-user Nix and is in general quite hacky. I still think this PR should be merged, as it allows for customization of `hashedMirrors`; even if we drop non-hashed mirrors in the future, this would still be useful for multi-user Nix setups (or otherwise to avoid setting the env variable).

Another possibility is to change `rewriteURL` to allow rewriting URLs "inside" the mirror list; this would be a bit more complex than the implementation in this PR (which is pretty much just taking the mirrors attrset from a config option instead of a hardcoded file), and potentially more difficult to change in the future if we get rid of mirrors entirely.
