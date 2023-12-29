From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `julia.withPackages` fails to build environment
Date: Fri, 29 Dec 2023 07:29:59 +0000
Message-ID: <277410.c1871808924@nixpkgs.nixlore.dev>
In-Reply-To: <277410@nixpkgs.nixlore.dev>
References: <277410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277410#issuecomment-1871808924
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm thinking we need to stick a `name` into the `fetchurl` call.

This works for this example if I add a name ending with `.tar.gz`. The problem, of course, is that Julia artifacts are not necessarily tarballs, but can be arbitrary files.

I think what we need to do is parse the artifact URL and determine if it's an archive that the default `unpackPhase` knows how to handle. If so, we keep using the current derivation, and otherwise replace it with a plain `fetchurl` call. Per the [Nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#ssec-unpack-phase), the supported archive extensions are:

* `.tar.gz`
* `.tgz`
* `.tar.Z`
* `.tar.bz2`
* `.tbz2`
* `.tbz`
* `.tar.xz`
* `.tar.lzma`
* `.txz`
* `.zip` ?

The manual may not perfectly match the actual code; the relevant part of the default `unpackPhase` is [here](https://github.com/NixOS/nixpkgs/blob/59fa082abdbf462515facc8800d517f5728c909d/pkgs/stdenv/generic/setup.sh#L1044).
