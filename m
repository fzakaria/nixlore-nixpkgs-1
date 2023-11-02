From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeRustPlatform prevents cargo*Hook from being spliced
Date: Thu, 02 Nov 2023 09:22:58 +0000
Message-ID: <263019.c1790359576@nixpkgs.nixlore.dev>
In-Reply-To: <263019@nixpkgs.nixlore.dev>
References: <263019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263019#issuecomment-1790359576
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @amjoseph-nixpkgs Is there a plan to solve this?

Yes.

The plan is:

1. After 23.11 branches off we will merge #263082.  It emits `lib.warn` lines for unspliced dependencies.  
2. Fix all of the `lib.warn` lines emitted by `nix-instantiate . -A nix-instantiate . -A pkgsCross.armv7l-hf-multiplatform.python3Packages.cryptography`.

I believe that once `2` is done, the `python3Packages.cryptography` issue will either be fixed (most likely), or some other issue will be revealed (possible but unlikely).

If you have spare time you can start on `2` without waiting for `1`.  Here are the warnings:

```
trace: warning: derivation ncurses:
                     unspliced build-host dependency ncurses
                       build=x86_64-unknown-linux-gnu
                       host=x86_64-unknown-linux-gnu
                       target=armv7l-unknown-linux-gnueabihf
                       For advice on fixing this, read the comment above the lib.warn that produced this message.

trace: warning: derivation python3:
                     unspliced build-host dependency python3
                       build=x86_64-unknown-linux-gnu
                       host=x86_64-unknown-linux-gnu
                       target=armv7l-unknown-linux-gnueabihf
                       For advice on fixing this, read the comment above the lib.warn that produced this message.

trace: warning: derivation !!no pname!!:
                     unspliced build-host dependency cargo-vendor-normalise
                       build=x86_64-unknown-linux-gnu
                       host=x86_64-unknown-linux-gnu
                       target=armv7l-unknown-linux-gnueabihf
                       For advice on fixing this, read the comment above the lib.warn that produced this message.

trace: warning: derivation !!no pname!!:
                     unspliced build-host dependency armv7l-unknown-linux-gnueabihf-cargo-1.72.1
                       build=x86_64-unknown-linux-gnu
                       host=x86_64-unknown-linux-gnu
                       target=armv7l-unknown-linux-gnueabihf
                       For advice on fixing this, read the comment above the lib.warn that produced this message.

trace: warning: derivation python3:
                     unspliced build-host dependency python3
                       build=x86_64-unknown-linux-gnu
                       host=x86_64-unknown-linux-gnu
                       target=armv7l-unknown-linux-gnueabihf
                       For advice on fixing this, read the comment above the lib.warn that produced this message.

trace: warning: derivation cryptography:
                     unspliced build-host dependency setuptools-rust-setup-hook
                       build=x86_64-unknown-linux-gnu
                       host=armv7l-unknown-linux-gnueabihf
                       target=armv7l-unknown-linux-gnueabihf
                       For advice on fixing this, read the comment above the lib.warn that produced this message.

trace: warning: derivation python3:
                     unspliced build-host dependency python3
                       build=x86_64-unknown-linux-gnu
                       host=x86_64-unknown-linux-gnu
                       target=armv7l-unknown-linux-gnueabihf
                       For advice on fixing this, read the comment above the lib.warn that produced this message.

```
