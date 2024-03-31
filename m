From: "sudoforge" <sudoforge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft: mark broken
Date: Sun, 31 Mar 2024 15:51:18 +0000
Message-ID: <299645.c2028804166@nixpkgs.nixlore.dev>
In-Reply-To: <299645@nixpkgs.nixlore.dev>
References: <299645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299645#issuecomment-2028804166
X-GitHub-Login: sudoforge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the warning is better than marking it broken, if only because this message shows the alternatives.

i believe that the message should be shown on `stderr` prior to `true` being evaluated:

> `trace e1 e2`
> > Evaluate `e1` and print its abstract syntax representation on standard error. Then return `e2`. This function is useful for debugging.

https://nixos.org/manual/nix/stable/language/builtins#builtins-trace

---

that said, it looks like emitting something to `stderr` [causes the `ofborg-eval` step to fail](https://gist.github.com/GrahamcOfBorg/32b161a5fbe588e0ecdb2a596b1375b7). perhaps it's not possible to use `builtins.trace` here after all.
