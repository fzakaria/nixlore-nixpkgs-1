From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: symbola
Date: Wed, 16 Jul 2025 00:22:14 +0000
Message-ID: <425166.c3076332365@nixpkgs.nixlore.dev>
In-Reply-To: <425166@nixpkgs.nixlore.dev>
References: <425166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425166#issuecomment-3076332365
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like archive.org has dropped some of its snapshots of https://dn-works.com/wp-content/uploads/2020/UFAS-Fonts/. The problem is in finding a single snapshot that contains all of the fonts (which is needed because the derivation uses a single URL base for all of the font files). By going to a snapshot of the parent directory, I was able to find a date that seems to work for all of them: https://web.archive.org/web/20221006174450/https://dn-works.com/wp-content/uploads/2020/

A strange thing is that when using an older version of nixpkgs I don't have this problem. It seems that the output hash of these fonts has changed, even though the hashes of the zip files haven't, so nix is able to pick up an older built version of these fonts, either from cache or from my store. It doesn't hit the problem until it needs to build new copies, at which point it's unable to obtain a copy of the sources because the snapshot URLs don't exist any more.

It seems that the changed output hash is due to a bunch of unrelated changes elsewhere in nixpkgs, such as in stdenv and bash.
