From: "nolith" <nolith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ghostscript-10.04.0
Date: Thu, 21 Nov 2024 16:54:09 +0000
Message-ID: <355377.c2491770571@nixpkgs.nixlore.dev>
In-Reply-To: <355377@nixpkgs.nixlore.dev>
References: <355377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355377#issuecomment-2491770571
X-GitHub-Login: nolith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If my understanding is correct, it is not a build time problem.

At runtime, ghostscripts expects to find `libgs` and it cannot find it.

In https://github.com/NixOS/nixpkgs/pull/355853 we are fixing the check but not the binary.

There is a post install check that runs `gs` and it fails because of the missing lib, so we set `DYLD_LIBRARY_PATH=$out/lib`, and now the check is green, but as soon as something else tries to use it, it fails again.

 I'm a newbie of nix, but I think the derivation should add something like `wrapProgram $out/bin/gs --set DYLD_LIBRARY_PATH  $out/lib` in the `postBuild` if we are on macOS.
