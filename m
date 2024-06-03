From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nyxt: 3.11.6 -> 3.11.7
Date: Mon, 03 Jun 2024 01:08:17 +0000
Message-ID: <316427.c2144105464@nixpkgs.nixlore.dev>
In-Reply-To: <316427@nixpkgs.nixlore.dev>
References: <316427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316427#issuecomment-2144105464
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wait, did quri upgrade actually break anything initially?

Yes. If I override quri on the top scope and run nixpkgs-review, 240 packages need to rebuilding and  many of them are broken. By the way, sbcl is also in the rebuild list.

> Hmm - here's a refactor idea. Maybe we should move nyxt out of packages.nix. It doesn't fit anymore - it was removed from quicklisp and is now being developed at a faster phase using tip of trunk libraries. But there's no buildLispApplication right now. It makes buildScript awkward (also in stumpwm).

I agree on a refactor. In fact most nyxt dependencies are different from the quicklisp ones. It is a good idea to move nyxt out of the lisp modules and package it in a seperate file. 
However, there are some issues should be fixed. At first, I don't know why the building process finds the built files in submodules in the nix store path instead of the tmp build path. Another question on `buildLispApplication`.
