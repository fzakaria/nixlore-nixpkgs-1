From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: limine
Date: Wed, 17 Apr 2024 11:13:40 +0000
Message-ID: <304746.c2061016222@nixpkgs.nixlore.dev>
In-Reply-To: <304746@nixpkgs.nixlore.dev>
References: <304746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304746#issuecomment-2061016222
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I added the derivation to nixpkgs, I decided to use --enable-all with the intention to create a Bootable image on a x86_64 platform that boots on all platforms.

I think this is a valid use case, especially if you are creating an EFI application with Rust that you easily can compile for x86, aarch64, and riscv. You can embed this into a Limine iso and add legacy boot capabilities additionally into that image.

Hence, I'd like to see the host tools being build for the host architecture but the bootloader files for all architectures.


Unfortunately, I don't have an aarch64 or riscv system to that the build..

We might could add a condition to the derivation: if x86_64 we build for all platforms, if we build on another architecture, we only build what the toolchain provides.
