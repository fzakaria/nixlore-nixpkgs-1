From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracexec: Packaging improvements
Date: Sat, 18 May 2024 14:39:03 +0000
Message-ID: <310158.c2118844349@nixpkgs.nixlore.dev>
In-Reply-To: <310158@nixpkgs.nixlore.dev>
References: <310158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310158#issuecomment-2118844349
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, this seems to introduce a build failure in the check phase on aarch64-linux:
```
error: linker `aarch64-linux-gnu-gcc` not found
```
@WilliButz No clue about that one. Should Rust aarch64 have a working GCC out of the box?

Edit:

I succeed to build it cross, which suggest to me that maybe something not specific to this package is broken:
```sh
NIX_PATH=nixpkgs=. nix-build '<nixpkgs>' --arg crossSystem '(import <nixpkgs/lib>).systems.examples.aarch64-multiplatform' --no-out-link -A tracexec
```
