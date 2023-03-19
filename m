From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Store derivation src data in a json file
Date: Sun, 19 Mar 2023 12:30:34 +0000
Message-ID: <295033.c1988793097@nixpkgs.nixlore.dev>
In-Reply-To: <295033@nixpkgs.nixlore.dev>
References: <295033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295033#issuecomment-1988793097
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We did this in GNOME package set in the past and it made doing updates manually annoying, having to change multiple files at the same time.

And tools would still need to scan Nix files to find `stdenv.srcFromJSON` (in case multiple sources are used, or if `stdenv.srcFromJSON` did not expose the file path in `src` attribute).

Or we would need to rely on a fragile convention that source is always stored in `src.json`. And if we added support for multiple sources, JSON would require it to be denormalized, which would make it easier to use inconsistent sources for packages like https://github.com/NixOS/nixpkgs/blob/bb16729664944850472d40b1c30012c17d45134e/pkgs/tools/graphics/gmic/default.nix#L53.

If we are to fix the fragility, the best way forward is probably making the updating tools AST-based.
