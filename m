From: "25pwn" <25pwn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capa: init 9.2.1
Date: Wed, 09 Jul 2025 19:05:34 +0000
Message-ID: <411848.c3053708444@nixpkgs.nixlore.dev>
In-Reply-To: <411848@nixpkgs.nixlore.dev>
References: <411848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411848#issuecomment-3053708444
X-GitHub-Login: 25pwn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had `flare-capa` packaged for a while, and I recently pushed it [here](https://codeberg.org/25pwn/repo/src/branch/main/nix/python-modules/flare-capa/default.nix). If anyone wants to use it, it's exposed via an overlay in a flake.

It's not complete yet. I removed the `ida-settings` dependency. I disabled some tests so the test coverage is not 100%:
- `test_binja_features` is disabled because it requires `binaryninja`
- `test_ghidra_features` is disabled because it requires `mandiant/Ghidrathon`
- `test_proto_conversion` is disabled because it `xpass`es(I don't know why)

Other than that all of the tests pass.

Therefore it should be good enough for most use cases.

Also, though this is an issue in general, it doesn't build for `python>=3.13` because `antlr4-python3-runtime~=4.9.0`(dependency via `stix2`->`stix2-patterns`->`antlr4-python3-runtime`) attempts to import from `typing.io`([in `python 3.13`, `typing.io` was merged into `typing` and removed](https://docs.python.org/3.12/library/typing.html#aliases-to-other-concrete-types)). This was fixed in `antlr4 4.10`, but upgrading to it also bumps the ATN version so it invalidates the tests. I believe backporting the fix to `antlr4 4.9` would be the best option, but I haven't done it yet.

I'll try to upstream these when I'm happy with it.
