From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: limine
Date: Tue, 10 Sep 2024 11:50:26 +0000
Message-ID: <304746.c2340449359@nixpkgs.nixlore.dev>
In-Reply-To: <304746@nixpkgs.nixlore.dev>
References: <304746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304746#issuecomment-2340449359
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps my mental model is wrong, but as long as a package can "fairly simple" cross-compile itself, it should do it, IMHO. Right? Limine can cross-compile easily with a clang/llvm toolchain but not a gcc toolchain. 

Btw: This is about **cross-compiling the bootlaoder artifacts and NOT the limine host tool! This is a big difference!** gcc is used to build the host tool for the host architecture and clang is used to cross-compile bootloader artifacts to create bootable images using the hosttool.

This used to work nicely for quite a few months in nixpkgs. Further, upstream this also works (not in Nix environment): https://github.com/limine-bootloader/limine/blob/v8.x/.github/workflows/check.yml

So my preferred solution is to make the clang/llvm build work again but keep `--enable-all` if it is possible.

I'll keep you posted. I don't want to spend too much time into it, but it is blocking my at the moment as well.
