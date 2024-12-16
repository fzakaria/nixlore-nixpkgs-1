From: "LongHairedHacker" <LongHairedHacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: stdenv on armv6l-linux (bootstrap tarball outdated ?)
Date: Mon, 16 Dec 2024 13:12:08 +0000
Message-ID: <364009.c2545598833@nixpkgs.nixlore.dev>
In-Reply-To: <364009@nixpkgs.nixlore.dev>
References: <364009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364009#issuecomment-2545598833
X-GitHub-Login: LongHairedHacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some more poking around. The failing tests are not actually tests for diffutils, they are tests from gnulib which are shipped alongside diffutils (probably to make sure you build against a working version of gnulib).
Those tests are already disabled when building under rosetta (see  [pkgs/tools/text/diffutils/default.nix#L36](https://github.com/NixOS/nixpkgs/blob/4f0dadbf38ee4cf4cc38cbc232b7708fddf965bc/pkgs/tools/text/diffutils/default.nix#L36), so that might be a similar thing.
I just extended that to `stdenv.hostPlatform.isAarch32` so that the tests are skipped for my build as well.
I'm not sure if they fail just under qemu. I don't have a powerfull enough armv6 system sitting around to attempt building  all the necessary things to test that.

Similarly gnugrep also fails one test. 
There is also code in place there to simply disable all tests under rosetta (see [pkgs/tools/text/gnugrep/default.nix#L35](https://github.com/NixOS/nixpkgs/blob/4f0dadbf38ee4cf4cc38cbc232b7708fddf965bc/pkgs/tools/text/gnugrep/default.nix#L35)) so again I did the same for `isAarch32`.

I've pushed everything to my nixpkgs fork if anyone wants to take a look: https://github.com/NixOS/nixpkgs/compare/master...LongHairedHacker:nixpkgs:update-armv56_bootstrap_tools

With those additional modifications I could build hello, so the boostrap files work all right from what I can tell.
