From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] Avoid top-level `with` in `pkgs/development`
Date: Wed, 20 Mar 2024 14:57:46 +0000
Message-ID: <297289.c2009774780@nixpkgs.nixlore.dev>
In-Reply-To: <297289@nixpkgs.nixlore.dev>
References: <297289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297289#issuecomment-2009774780
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By judging the rebuild count. There is no semantic change.

ofborg has blind spots, the change still needs to be verified by careful review.

> You'll see that many similar changes to reduce the number of `with` expressions at a top-level scope have been merged.

Nixpkgs has no code style or global guidelines. Consequently, code style and conventions differ troughout it. In the absence of a RFC supported decision, it is best to defer the decision to the people working with the code in question, the maintainers on a case-by-case basis.

> The first way is to replace every location that got its symbols from `foo` with `foo.symbol` where previously there was just `symbol`. This induces a change everywhere in the file and makes longer symbols everywhere. It's also nigh impossible to do mechanically, and therefore is error-prone.
> 
> The second way is the one I've used here. `with foo` is replaced with `let inherit (foo) all used symbols; in`. This contains the change to the top of the file, is able to be performed mechanically, and directly corresponds to the previous semantics.

It does *not* correspond to the previous semantics – otherwise this change would be pointless. With this change the “imported” symbols will shadow existing symbols of the same name when they didn't before. It needs to be verified that this isn't the case anywhere. Notably, the other approach wouldn't have this problem (but the inflated diff you mention).
