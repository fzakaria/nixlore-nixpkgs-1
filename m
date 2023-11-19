From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc962: could not execute: otool
Date: Sun, 19 Nov 2023 05:37:57 +0000
Message-ID: <267250.c1817754206@nixpkgs.nixlore.dev>
In-Reply-To: <267250@nixpkgs.nixlore.dev>
References: <267250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267250#issuecomment-1817754206
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@avdv Thanks for reporting this.

I'm not sure any of the Haskell maintainers are that knowledgeable about aarch64-darwin.  You may not get any help with this unless you're willing to investigate yourself.

My guess is that this at least has something to do with the differences between the GHC expressions for 9.4 and 9.6, where 9.6 is based on Hadrian:

- https://github.com/NixOS/nixpkgs/blob/ff562fa5fc91523e2222ee5dc4600162a775eddb/pkgs/development/compilers/ghc/9.4.7.nix

vs

- https://github.com/NixOS/nixpkgs/blob/ff562fa5fc91523e2222ee5dc4600162a775eddb/pkgs/development/compilers/ghc/9.6.3.nix
