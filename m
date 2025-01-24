From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP nixosTests: no aliases allowed
Date: Fri, 24 Jan 2025 22:25:52 +0000
Message-ID: <370075.c2613509143@nixpkgs.nixlore.dev>
In-Reply-To: <370075@nixpkgs.nixlore.dev>
References: <370075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370075#issuecomment-2613509143
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know the line of code that imports pkgs for nixosTests, but setting config.allowAliases = false for that import would also accomplish that aim.

Yeah I think I'd prefer that. @atemu has a point that a test shouldn't be skipped if a kernel fails to evaluate (which may also be a regression).

You could just alter the `pkgs ? ...` expression in `kernel-generic.nix`, that'd cover the `nix-build nixos/tests/kernel-generic.nix` case. Not entirely sure, what to do about `nixosTests`, perhaps with some fiddling in `all-tests.nix`.

That being said, don't we require that nixpkgs must evaluate with `allowAliases = false;`? Any reason we're not doing that for NixOS (and its tests)? I'm wondering if that'd be the thing to do here, even though it's way more invasive.
