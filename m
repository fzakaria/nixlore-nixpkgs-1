From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anki: 24.06.2 -> 24.06.3, rust 1.80 fix
Date: Sat, 10 Aug 2024 12:36:37 +0000
Message-ID: <333602.c2281508587@nixpkgs.nixlore.dev>
In-Reply-To: <333602@nixpkgs.nixlore.dev>
References: <333602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333602#issuecomment-2281508587
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 333602` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built:

- anki
- anki-sync-server
- anki.dist
- anki.doc
- anki.man
- ki
- ki.dist
- mnemosyne
- mnemosyne.dist

Two things that stick out to me:

1. Did the `Cargo.lock` really not change at all for 24.06.3?

2. Since we already vendor the `Cargo.lock`, we don’t need to also have a patch for it. You can just add `ln -sf ${./Cargo.lock} Cargo.lock` to `postPatch`.
