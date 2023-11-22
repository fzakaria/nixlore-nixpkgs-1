From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.pycairo: backport test fix
Date: Wed, 22 Nov 2023 23:09:31 +0000
Message-ID: <269158.c1823612838@nixpkgs.nixlore.dev>
In-Reply-To: <269158@nixpkgs.nixlore.dev>
References: <269158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269158#issuecomment-1823612838
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 269158` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- fahcontrol
- neard
- neard.dev

Both `fahcontrol` and `neard` builds when invoked manually with `NIXPKGS_ALLOW_INSECURE=1 NIXPKGS_ALLOW_UNFREE=1`. LGTM, thanks.

> Do we even need this library at this point? Could we remove it completely instead?

As long as someone is willing to put effort into maintaining it, like this pr, i think it's worth keeping. `python2-modules` has only 32 folders in it, and only occupies 144k when unpacked. And as you point out, it doesn't consume any Hydra compute either.

Seems like `neard` can be bumped, according to repology
