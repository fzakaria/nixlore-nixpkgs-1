From: "elfenermarcell" <elfenermarcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pgloader: man page missing
Date: Wed, 29 Jan 2025 16:06:53 +0000
Message-ID: <377042.c2622067811@nixpkgs.nixlore.dev>
In-Reply-To: <377042@nixpkgs.nixlore.dev>
References: <377042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377042#issuecomment-2622067811
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I've figured out:
- the release tarball used in the nix package doesn't contain the documentation at all
- pgloader's git repo does have a docs folder, that sucessfully makes a manpage with sphinx
- most of the nix package would need be changed to use the git repo since the release tarball contains aditional files
- I suppose the doc folder could be fetched separately, but I don't think that's the _correct_ solution

So someone who actually understand the build process of this could rewrite the package.nix.

> I had hoped I could somehow inspect the build folder from the derivation just before the [installPhase](https://github.com/NixOS/nixpkgs/blob/2b4230bf03deb33103947e2528cac2ed516c5c89/pkgs/by-name/pg/pgloader/package.nix#L57) here, but I'm relatively new to NixOS and have so far been unable to figure out how :X

Run `nix-shell -A pgloader` from the top of the nixpkgs repo and then you can run `unpackPhase`, `buildPhase`, etc. from the shell manually (Make sure to cd to the unpacked source in the current directory after unpackPhase, it doesn't do that automatically.).
