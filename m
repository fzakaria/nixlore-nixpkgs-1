From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdb cannot access libcc1.so plugin
Date: Mon, 30 Sep 2024 08:23:13 +0000
Message-ID: <342904.c2382433838@nixpkgs.nixlore.dev>
In-Reply-To: <342904@nixpkgs.nixlore.dev>
References: <342904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342904#issuecomment-2382433838
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, `nixpkgs` disabled `libcc1` with `pkgs/development/compilers/gcc/common/configure-flags.nix:    ++ lib.optional disableGdbPlugin "--disable-libcc1"`.

I think the primary motivation was only unexpected `libstdc++` references to the bootstrap compiler (as opposed to booted compiler, another negative side-effect of `--disable-bootstrap`): https://github.com/NixOS/nixpkgs/pull/216237/commits/24b07fc9e5216d8ae22205c2f8c688e2738d8502
