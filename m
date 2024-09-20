From: "rennsax" <rennsax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xmake is broken
Date: Fri, 20 Sep 2024 05:07:02 +0000
Message-ID: <342966.c2362833769@nixpkgs.nixlore.dev>
In-Reply-To: <342966@nixpkgs.nixlore.dev>
References: <342966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342966#issuecomment-2362833769
X-GitHub-Login: rennsax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is false. Try and rebuild today and you will see that it's the same date. This is due to the usage of `SOURCE_DATE_EPOCH` which is set to the youngest mtime of a file in the tarball which corresponds with the release date in most cases.

So it's not necessary to build all binary with `SOURCE_DATE_EPOCH=315532800` like `setup.sh` does [here](https://github.com/NixOS/nixpkgs/blob/b7a0ca2c5b62ccab2b20b4ac148b4275d32b9647/pkgs/stdenv/generic/setup.sh#L534-L540)? Just need to ensure `SOURCE_DATE_EPOCH` is the same when realizing the derivation?

> That smells like a packaging bug.

> You are always free to create draft PRs.

Thanks, let's discuss in the new PR.
