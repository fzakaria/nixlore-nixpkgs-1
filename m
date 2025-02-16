From: "W95Psp" <W95Psp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fstar: 2024.09.05 -> 2025.03.25
Date: Sun, 16 Feb 2025 15:57:30 +0000
Message-ID: <374917.c2661497006@nixpkgs.nixlore.dev>
In-Reply-To: <374917@nixpkgs.nixlore.dev>
References: <374917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374917#issuecomment-2661497006
X-GitHub-Login: W95Psp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

F* is distributed with both z3 `4.8.5` and z3 `4.13.3` actually :/
Thus, F* expects the binaries `z3-4.8.5` and `z3-4.13.3` to be in PATH. (see https://github.com/FStarLang/FStar/blob/1daf4671907ac7962f786abb14e8ad15b721a03e/src/basic/FStarC.Find.Z3.fst#L28C5-L44)

F* proofs depends in subtle ways on specific hard-coded Z3 versions: some project will expect `4.8.5` (this is by default I believe), while other will expect `4.13.3`.

So we really need to ship those two binaries `z3-4.8.5` and `z3-4.13.3` in the nixpkgs version of F*, otherwise some proofs will break :(
But since `4.8.5` already exists in nixpkgs and you added a `4.13.3`, that's just a matter of wrapping/renaming I guess.

Otherwise that looks much nicer than before :)
