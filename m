From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/stage.nix: move most nixpkgs sets to variants
Date: Sat, 17 May 2025 18:35:16 +0000
Message-ID: <400351.c2888530195@nixpkgs.nixlore.dev>
In-Reply-To: <400351@nixpkgs.nixlore.dev>
References: <400351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400351#issuecomment-2888530195
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then we'll be in the same situation as before where we would essentially have `pkgsLLVM`, `pkgsBolt`, etc. What difference does it give aside from having a different name and being easier to access via the CLI?

`pkgsLLVM` or `llvm.pkgs` and `pkgsStatic` or `static.pkgs` communicate a sense of "somebody cares about this". It's a *curated* set of options, with higher chances of actually working. Especially when you set up CI for the LLVM part :).

But a nice CLI interface for experimentation like `pkgsBolt` shouldn't imply any of that. We'd not only have `useBolt` as an option, but **all** options that you can set on platforms etc.

This also means that opening an issue like "build failure for `llvm.pkgs.xxx`" is valid. But an issue like "build failure for `useBolt.pkgs.xxx`" is not so much, because it's much less "supported".

Also, do you really want to open a PR that creates another pkgs set when you want to make some *quick* experiments via CLI? That's kind of the opposite of what the CLI interface should actually do for us - it should be quick and not need to open a PR for it.

Also, the new entrypoint would be designed with composability in mind from the start. Doing something like `llvm.static.pkgs.hello` should not be a problem (not that it needs to actually *work*, but the resulting nixpkgs call should have the expected configuration!). This is currently not the case and not easily retrofitted on the current system - trust me, I have tried and failed multiple times the last year :D.

And yes, eval is faster! You only need to eval nixpkgs once, no matter how many options you compose!
