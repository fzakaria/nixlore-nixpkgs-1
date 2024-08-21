From: "matko" <matko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `swiProlog` with lsp in `extraPacks` no longer builds
Date: Wed, 21 Aug 2024 14:53:03 +0000
Message-ID: <336326.c2302251718@nixpkgs.nixlore.dev>
In-Reply-To: <336326@nixpkgs.nixlore.dev>
References: <336326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336326#issuecomment-2302251718
X-GitHub-Login: matko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that with 9.1.21, swi-prolog + lsp-server builds just fine, even with the latest packaging. Something must indeed have changed upstream. 9.1.22 is the first version that stops building for me.
The [changelog](https://www.swi-prolog.org/ChangeLog?branch=development&from=9.1.21&to=9.1.22) notes that the pack system got a refactor at that point, so that's probably what is going on here, but nothing indicates a sudden need for git.

If git is now necessary for pack installation (even if we already pre-cloned everything) it should be a dependency.

@JanWielemaker any idea why git became necessary here?
