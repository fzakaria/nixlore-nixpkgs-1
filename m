From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mixRelease fails when cross compiling under QEMU
Date: Sun, 16 Mar 2025 20:56:23 +0000
Message-ID: <390192.c2727642789@nixpkgs.nixlore.dev>
In-Reply-To: <390192@nixpkgs.nixlore.dev>
References: <390192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390192#issuecomment-2727642789
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking for cross-comp in nix should be done with `!(lib.systems.equals (lib.systems.elaborate stdenv.buildPlatform) (lib.systems.elaborate stdenv.hostPlatform))`.

I don't know how to even go about checking at eval-time if emulated compilation is being used in nix, ~~but at build-time you could use a bash `if` statement to check the value of `systemd-detect-virt` to ensure that it's not `none`. (That sounds massively hacky and undesirable in general, though.)~~ EDIT: that doesn't work, since builds are sandboxed either way.
