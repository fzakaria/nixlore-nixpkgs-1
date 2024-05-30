From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: guide for using `let in` vs `rec` vs `finalAttrs`
Date: Thu, 30 May 2024 06:58:57 +0000
Message-ID: <315337.c2138814370@nixpkgs.nixlore.dev>
In-Reply-To: <315337@nixpkgs.nixlore.dev>
References: <315337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-2138814370
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was (and still am, I guess) one of those nitpickers and I think what really needs to happen here is to standardize the `finalAttrs` pattern so that it's not only applicable to `mkDerivation`s. Nowadays I don't even nitpick `rec`s appearing in other builders and change them to let-ins, but when I didn't change that in one of my own PRs I got nitpicked for that :sweat_smile: 

It almost feels pedantic, in a way, with the rule being more of a dogma, and the rationale behind it not being at all clear to new contributors and the applicability of it still very limited. We should really try to explain things more, come to a common standard, and make that standard applicable to everything.

Perhaps a table could serve as a brief explanation as to why one pattern may be preferred over the other?

|Pattern|Overridability|Readability|Applicability|
|-|-|-|-|
|`rec`|:x: Does not automatically respond to `override`s|:x: Recursive variables could be hard to spot and locate in a large file|:heavy_check_mark: All builders|
|`let in`|:x: Does not automatically respond to `override`s|:heavy_check_mark: Variables are clearly defined in the `let` portion, and used in the `in` portion|:heavy_check_mark: All builders|
|`finalAttrs`|:heavy_check_mark: Automatically responds to `override`s|:heavy_check_mark: Recursive variables are explicitly prefixed with `finalAttrs` or inherited from `finalAttrs`|:warning: Only `mkDerivation` and a few other builders (e.g. `buildRustPackage`, `buildGoModule`, etc.)|

Also, the *existence* of `finalAttrs` is buried in a [tiny chapter in the huge Nixpkgs manual](https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes), which nobody would even know of were it not for the recent surge of its use. I think there should also be more coverage of this pattern elsewhere in the scattered Nix docs, so that new contributors could be made aware of it before they start contributing. The explanation of the differences between `rec` and `finalAttrs` is also terribly unclear and not backed up with concrete examples, like so:
```nix
let 
  withRec = stdenv.mkDerivation rec {
  	pname = "with-rec";
  	version = "0.1.0";
  	
  	src = fetchFromGitHub {
  	  owner = "example";
  	  repo = "example";
  	  rev = "v${version}";
  	  hash = "...";
  	};
  };
  withFinalAttrs = stdenv.mkDerivation (finalAttrs: {
  	pname = "with-rec";
  	version = "0.1.0";
  	
  	src = fetchFromGitHub {
  	  owner = "example";
  	  repo = "example";
  	  rev = "v${finalAttrs.version}";
  	  hash = "...";
  	};
  });
in
lib.trace (withRec.overrideAttrs { version = "0.2.0"; }).src.rev # v0.1.0
lib.trace (withFinalAttrs.overrideAttrs { version = "0.2.0"; }).src.rev # v0.2.0
{};
``
