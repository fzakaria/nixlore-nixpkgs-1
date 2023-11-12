From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Test the perf impact of inheriting from lib
Date: Sun, 12 Nov 2023 18:36:26 +0000
Message-ID: <266886.rc1390460519@nixpkgs.nixlore.dev>
In-Reply-To: <266886.rc1390310473@nixpkgs.nixlore.dev>
References: <266886@nixpkgs.nixlore.dev> <266886.rc1390310473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266886#discussion_r1390460519
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -3,6 +3,42 @@
>  stdenv:
>  
>  let
> +  inherit (lib)

> adds 118 lines. I don't consider that concise.
> 
> Using `with` instead, to eliminate those 118 lines, would make the code significantly less-readable.

These two sentences seem contradictory. I agree with the latter.
For me concision only matters locally, so I'm happy to ignore those lines.
We already have plenty of those in `lib/` and I'm never annoyed with them, because I don't see them when jumping between functions.
If this is a problem for you, please sort out a jump to definition solution and/or search integration in your editor. It's pretty much a prerequisite for being productive in any non-trivial codebase.
