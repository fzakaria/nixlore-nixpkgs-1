From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor texinfo and update 7.0.3 -> 7.1
Date: Wed, 05 Jun 2024 11:11:38 +0000
Message-ID: <289690.c2149549761@nixpkgs.nixlore.dev>
In-Reply-To: <289690@nixpkgs.nixlore.dev>
References: <289690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289690#issuecomment-2149549761
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Concerning `make-*.nix` vs `common.nix`

```
$ find pkgs -iname 'make-*.nix' | grep -vE -- '-bootstrap|-deps|-fonts|-initrd|-conf|-test|-rules|-tarball|-derivation|-package-set' | wc -l
7
$ find pkgs -iname 'common.nix' | wc -l
50
```

Most of `make-*.nix` files are for making distinct special build outputs, as my filtering out above shows. The leftover 7 do things similar to this, yes. And, sure, some of the `common.nix`es are also irrelevant but, still, `common.nix` scheme is much more common for what you are doing here, which is why `texinfo` expression uses it on `master`.

The only package that follows the exact pattern (with the attribute names and file names) you are following here that I can find in `nixpkgs` is `icu`, which was recently refactored in a similar way in b5ec6b57951f45054a0f014e99a52d0e0fefffc8, but that refactor is much smaller than this (and I'd also argue for renaming `make-icu.nix` into `common.nix` to follow the common case there).

Can you separate the minimal change needed for the package update into a separate PR instead?
