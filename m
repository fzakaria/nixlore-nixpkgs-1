From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: unvendor Cargo.lock
Date: Thu, 16 Nov 2023 01:52:01 +0000
Message-ID: <267762.c1813636247@nixpkgs.nixlore.dev>
In-Reply-To: <267762@nixpkgs.nixlore.dev>
References: <267762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267762#issuecomment-1813636247
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahhh yes, I remember the details of `Cargo.lock` for `buildRustPackage` now. No, IFD is not allowed in Nixpkgs itself, so we have to forbid this. That's my fault for not remembering this gotcha, because...

Normally, this *could* be supported without the lockfile, but the problem is that you need `Cargo.lock` whenever the package in question has Git dependencies. Which the `bch-bindgen` library does, and is required as a dependency of the `rust-src` crate, now that I'm looking at the source.

So, I'm afraid this will have to go on hold. Instead, we should modify `bcachefs-tools` to use a custom update script that can update the version, src hash, cargoHash, *and* the lock file all at once. That will at least make updating it not so much of a pain in the ass. There are some examples of this stuff around, but I can write a patch for this.

In the meantime, I'm afraid this will have to be held here.
