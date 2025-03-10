From: "nikitax44" <nikitax44@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ecc-rs: use `set` instead of `prefix` in wrapper
Date: Mon, 10 Mar 2025 19:16:06 +0000
Message-ID: <388749.c2711589557@nixpkgs.nixlore.dev>
In-Reply-To: <388749@nixpkgs.nixlore.dev>
References: <388749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388749#issuecomment-2711589557
X-GitHub-Login: nikitax44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but if I remove the `-i` flag, the issue in #388518 arises again

the `clang-wrapped` reads the `NIX_HARDENING_ENABLE` env var (`env -u NIX_HARDENING_ENABLE ./result/bin/ecc-rs a.bpf.c` works fine). It either should be unset by the `wrapProgram` or the `clang-unwrapped` should be used instead.
