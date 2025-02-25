From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixForLinking: init
Date: Tue, 25 Feb 2025 18:44:12 +0000
Message-ID: <384099.c2682964443@nixpkgs.nixlore.dev>
In-Reply-To: <384099@nixpkgs.nixlore.dev>
References: <384099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384099#issuecomment-2682964443
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At a minimum, `nix` should be Nix, and the alias/metapackage should instead get the fresh new name.

I worry that nixpkgs maintainers will not remember to use the alias, which will cause it to be regularly busted for your use cases; namely: testing with `nix = nixVersions.git`. That's why *at least* the C++ API and maybe C API has to be pinned to stable, because it is so fragile, even as other usages of `nix` remain on whatever it is overridden to, which is what this PR achieves. The CLI doesn't break nearly as often, but there was a breaking `nix show-config` -> `nix config show` change in IIRC 2.20 where a version comparison to a prerelease version was put into `nixos/` to manage it.

And for *that* use case, which should be in the critical path of pre-release QA for nix, you absolutely need a separate nixForLinking, because the [C++ API regularly gets broken in major and rarely minor versions](https://github.com/lf-/nix-doc/blob/main/plugin/build.rs#L84-L110) so changing `nix` to even different versions of nix is not feasible.

It would be nice if we could figure out a way to *break* usages of pkgs.nix for linking to require people to do the right thing, but let's deal with this one step at a time.
