From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: treewide: use stdenv's {configure,c?make}Flags instead of hooks
Date: Thu, 11 Apr 2024 16:38:39 +0000
Message-ID: <302314.c2050091581@nixpkgs.nixlore.dev>
In-Reply-To: <302314@nixpkgs.nixlore.dev>
References: <302314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302314#issuecomment-2050091581
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave this another iteration and harmonized all usages of $$out, $(out) in `configureFlags` with the `placeholder` function.

I also moved all adjustments of `configureFlags` made in `preConfigure` to the top-level `configureFlags` attribute itself.

Grepping through nixpkgs with `\$\((out|bin|dev|lib|doc)\)` also reveals around 1400 instances where we use Make-style variable substitution mostly in `{make,build,install}Flags`.

I would like to get some more opinions, on whether we also like to harmonize these cases with `placeholder`. I am all for it. I would just like to some more feedback consensus before making the changes..
