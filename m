From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Treewide Nix reformat pass 1 [skip treewide]
Date: Fri, 28 Jun 2024 08:30:51 +0000
Message-ID: <322537.c2196405557@nixpkgs.nixlore.dev>
In-Reply-To: <322537@nixpkgs.nixlore.dev>
References: <322537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322537#issuecomment-2196405557
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say we should block on https://github.com/NixOS/nixfmt/issues/153. There are also many issues about either awkward formatting result or implementation correctness. It's no good to race reformatting everything before that.

> This was done with this script in ~40 seconds

This sounds too long to me. If the whole-repo checking takes too long, it blocks auto-checking in git commit hook.
`fd -e nix --exec-batch nixfmt` takes 1:49.27 (~110s) on my machine and nixfmt is single-threaded. `nixfmt --check` on formatted files takes almost the same time.
