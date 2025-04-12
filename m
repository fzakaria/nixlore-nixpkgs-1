From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Eval check not catching certain eval errors
Date: Sat, 12 Apr 2025 18:01:43 +0000
Message-ID: <397184.c2798930036@nixpkgs.nixlore.dev>
In-Reply-To: <397184@nixpkgs.nixlore.dev>
References: <397184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397184#issuecomment-2798930036
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This comes from the fact that packages whose failures can be caught with `builtins.tryEval` are ignored. This happens both when [determining the attributes to evaluate](https://github.com/NixOS/nixpkgs/blob/ca82b3ec2b85899573cf03075021bc2eb0b585a8/pkgs/top-level/release-attrpaths-superset.nix#L167-L176) (which doesn't fail for `refine` because you can `builtins.seq refine null` without an error) and in `nix-env` itself (which tries to actually evaluate `refine.outPath`, which fails -> ignored).

In this case it's not ideal, but I believe the same mechanism is used to hide unfree packages and packages not supported on the current architecture. Don't immediately have any good ideal for how to improve this.
