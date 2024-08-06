From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: stm32loader
Date: Tue, 06 Aug 2024 16:57:10 +0000
Message-ID: <332715.c2271735963@nixpkgs.nixlore.dev>
In-Reply-To: <332715@nixpkgs.nixlore.dev>
References: <332715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332715#issuecomment-2271735963
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra builds (never build successfully on python 3.12):
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.python312Packages.stm32loader.x86_64-linux
https://hydra.nixos.org/build/267610720

Upstream seems to be have been hit by this:
https://github.com/python/cpython/issues/100690
which was made into an error with python 3.12

This assert was always true:
https://github.com/florisla/stm32loader/blob/c56da3ddf552df033f5445963b0a0fce0259125f/tests/unit/test_bootloader.py#L216
