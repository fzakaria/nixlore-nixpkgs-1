From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xmake is broken
Date: Sun, 22 Sep 2024 08:08:53 +0000
Message-ID: <342966.c2365944682@nixpkgs.nixlore.dev>
In-Reply-To: <342966@nixpkgs.nixlore.dev>
References: <342966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342966#issuecomment-2365944682
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So it's not necessary to build all binary with `SOURCE_DATE_EPOCH=315532800` like `setup.sh` does [here](https://github.com/NixOS/nixpkgs/blob/b7a0ca2c5b62ccab2b20b4ac148b4275d32b9647/pkgs/stdenv/generic/setup.sh#L534-L540)? Just need to ensure `SOURCE_DATE_EPOCH` is the same when realizing the derivation?

Correct. We just need a constant date encoded in binaries rather than whatever `time()` spits out at build-time to gain reproducibility. It doesn't matter which date that is.

(For the Nix store's mtime normalisation it's different as that's global for all derivations rather than a per-derivation attribute.)
