From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sile, sile.dev sile.doc sile.man on darwin since 0.15.6
Date: Mon, 02 Dec 2024 21:53:57 +0000
Message-ID: <361005.c2513008584@nixpkgs.nixlore.dev>
In-Reply-To: <361005@nixpkgs.nixlore.dev>
References: <361005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361005#issuecomment-2513008584
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copied from [here](https://github.com/sile-typesetter/sile/pull/2186#issuecomment-2511548400):

> I also see:
> 
> ```
> sile> Makefile.am:70: error: 'rusile.so' is not a standard library name
> sile> Makefile.am:70: did you mean 'librusile.a'?
> ```
> 
> Which maybe related to [NixOS/nixpkgs#361005](https://github.com/NixOS/nixpkgs/issues/361005) .

This may or may not be related and *should* just be a warning — and stems from the fact that we're both stretching Cargo's limits of interfacing with another build system and GNU Autotools ability to understand modern language tooling here.

I need to figure out how to get my hands on an actual Darwin build so I can look at how the C generated modules turned out over there and see if the Rust generated modules are matching that and can be linked and installed the same way like we're trying to do.

Also I'd like to understand how this didn't turn up as a problem in CI in the first place...
