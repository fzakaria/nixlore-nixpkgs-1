From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init programs.gns3
Date: Sun, 26 Nov 2023 14:33:21 +0000
Message-ID: <270005.c1826800129@nixpkgs.nixlore.dev>
In-Reply-To: <270005@nixpkgs.nixlore.dev>
References: <270005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270005#issuecomment-1826800129
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the difference with "inherit(lib)"? Isn't the effect the same?

"The effect" is not the only thing that matters - even because `inherit (lib)` is not equivalent to `with lib`.

It is about control and predictability.

If you have some knowledge about Python, `with lib` is similar to `from lib import *`.
You are bringing all the functions from `lib` into the scope of  the whole file.
On the other hand, `inherit (lib) mkOption mdDoc` is similar to `from lib import mkOptions mdDoc`, bringing only the specified functions into the scope.

> Does that mean that " with maintainers; " should also be an "inherit(maintainers)"?

Ideally, `with` should be abolished. Copying the [best practices](https://nix.dev/guides/best-practices.html) guide:

> 1. Static analysis can’t reason about the code, because it would have to actually evaluate the with'ed file to see which names are in scope.
> 2. The scoping rules are not intuitive
> 3. When more than one with is used, it’s not clear anymore where the names are coming from.

> BTW, this is taken from the firefox programs module.

Many failures do not make a success.

https://github.com/NixOS/nixpkgs/issues/208242
