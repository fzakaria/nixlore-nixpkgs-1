From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.lspce: make users be able to override it
Date: Thu, 25 Jul 2024 00:23:21 +0000
Message-ID: <329709.c2249107945@nixpkgs.nixlore.dev>
In-Reply-To: <329709@nixpkgs.nixlore.dev>
References: <329709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329709#issuecomment-2249107945
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, thinking a little bit more, the override that I cited as a bug in the links above is indeed an expected outcome here.

E.g.: if I create a custom overlay that overrides GCC, say `gcc-inject-fences`, it is expected that this GCC will affect `stdenv` and the whole tree as a consequence.

Nonetheless, I think this code is similar in purpose to my old proposal: the lspce-elisp code now has lspce-module as an explicit input.
So, why not to expose `lspce-module` as a legitimate package - as an expression inside `pkgs/by-name/lspce-module/package.nix`?

Since the idea is to allow the override of `lspce-module`, exposing it makes it even more discoverable.

------------------------------------------------

> I think making melpaBuild (and elpaBuild and trivialBuild ) understand the finalAttrs pattern can help. I think it is doable and will create a PR later.

Regardless what I said before, this will be nice!
