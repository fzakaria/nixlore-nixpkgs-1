From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: load structured attributes in all bash builders consistently
Date: Wed, 11 Dec 2024 18:18:18 +0000
Message-ID: <357053.c2536793441@nixpkgs.nixlore.dev>
In-Reply-To: <357053@nixpkgs.nixlore.dev>
References: <357053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357053#issuecomment-2536793441
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> keep the `-f .attrs.sh` fallback (meh).

I added the fallback back in. I *think* we should be good to only have this in the default builder. Whenever we enter a fakeroot like in the etc test or in dockerTools, we will already have a fixed NIX_ATTRS_SH_FILE because stdenv was sourced once.

This also means we don't need the version bump for 2.3 right now anymore. This would only be relevant if we disallowed nix versions 2.4 - 2.12 and non-latest 2.13/2.14 at the same time as mentioned above. Thus, marking as ready again.
