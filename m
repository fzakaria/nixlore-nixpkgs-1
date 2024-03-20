From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] cudaPackages: enable cross-compilation (take two)
Date: Wed, 20 Mar 2024 03:37:12 +0000
Message-ID: <279952.c2008614361@nixpkgs.nixlore.dev>
In-Reply-To: <279952@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952#issuecomment-2008614361
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh joy, looks like `cc-wrapper` (by way of `stdenvAdapters.useLibsFrom`) might not be creating some symlinks we need.
> 
> ```
> [connorbaker@nixos-desktop:~/nixpkgs]$ ls "$(nix eval --raw --impure .#pkgsCross.aarch64-multiplatform.gcc12Stdenv.cc.out.outPath)/bin"
> warning: Git tree '/home/connorbaker/nixpkgs' is dirty
> warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
> aarch64-unknown-linux-gnu-addr2line  aarch64-unknown-linux-gnu-c++filt  aarch64-unknown-linux-gnu-gcc      aarch64-unknown-linux-gnu-nm       aarch64-unknown-linux-gnu-size
> aarch64-unknown-linux-gnu-ar         aarch64-unknown-linux-gnu-cpp      aarch64-unknown-linux-gnu-gprof    aarch64-unknown-linux-gnu-objcopy  aarch64-unknown-linux-gnu-strings
> aarch64-unknown-linux-gnu-as         aarch64-unknown-linux-gnu-dwp      aarch64-unknown-linux-gnu-ld       aarch64-unknown-linux-gnu-objdump  aarch64-unknown-linux-gnu-strip
> aarch64-unknown-linux-gnu-c++        aarch64-unknown-linux-gnu-elfedit  aarch64-unknown-linux-gnu-ld.bfd   aarch64-unknown-linux-gnu-ranlib
> aarch64-unknown-linux-gnu-cc         aarch64-unknown-linux-gnu-g++      aarch64-unknown-linux-gnu-ld.gold  aarch64-unknown-linux-gnu-readelf
> 
> [connorbaker@nixos-desktop:~/nixpkgs]$ ls "$(nix eval --raw --impure .#pkgsCross.aarch64-multiplatform.cudaPackages.backendStdenv.cc.out.outPath)/bin"
> warning: Git tree '/home/connorbaker/nixpkgs' is dirty
> warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
> addr2line  ar  as  c++filt  dwp  elfedit  gprof  ld  ld.bfd  ld.gold  nm  objcopy  objdump  ranlib  readelf  size  strings  strip
> ```

With the most recent changes in #281371, the outputs match.
