From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: Test for broken URLs in `manpage-urls.json`
Date: Thu, 14 Dec 2023 20:43:02 +0000
Message-ID: <273773.rc1427263718@nixpkgs.nixlore.dev>
In-Reply-To: <273773.r1782696255@nixpkgs.nixlore.dev>
References: <273773@nixpkgs.nixlore.dev> <273773.r1782696255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273773#discussion_r1427263718
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/doc/check-manpage-urls.py b/maintainers/scripts/doc/check-manpage-urls.py

Oh and if we run it in CI, I guess this doesn't need to be a maintainer script. Probably `pkgs/test/check-manpage-urls/run.py` would be a good place, you can put the docs in a `README.md` next to it. Though we probably don't want to add it to `pkgs/test/default.nix`, because then it would get built by Hydra (since it's impure).

I'm not very sure though, Nixpkgs needs a better structure for this, I'll request some reviews by others.
