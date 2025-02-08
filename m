From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: restore output of static lib
Date: Sat, 08 Feb 2025 15:34:30 +0000
Message-ID: <379188.c2645789423@nixpkgs.nixlore.dev>
In-Reply-To: <379188@nixpkgs.nixlore.dev>
References: <379188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379188#issuecomment-2645789423
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No. It was indeed my _fault_ to `--disable-libs` in the earlier commits, and the default builds of `racket` _should_ contain the libraries. My only doubt is where the changes should be made. The patch I gave [above](https://github.com/NixOS/nixpkgs/pull/379188#issuecomment-2641831125) does exactly the same as [yours](https://github.com/NixOS/nixpkgs/pull/379188/files#diff-d20d29f95599a7504a758ca15d7872eef98d0bfcc667bb33260ee412f43081aa), except that it works from `all-packages.nix` and thus the user can override `stdenv` itself _alternatively_ to its attributes to get different outputs. By "user" I mean some hypothetical end users; I'm _not_ persuading you to give up this PR and make a personal overlay.

[`stdenvAdapters.makeStaticLibraries`](https://github.com/nixos/nixpkgs/blob/master/pkgs/stdenv/adapters.nix#L123) only adds (in my case, removes) some flags and _won't_ "build all of Racket (or its dependencies) in 'isStatic' mode".
