From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: add mapAttrsToListRecursive(Cond) function
Date: Sat, 12 Apr 2025 15:32:43 +0000
Message-ID: <395160.c2798876922@nixpkgs.nixlore.dev>
In-Reply-To: <395160@nixpkgs.nixlore.dev>
References: <395160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395160#issuecomment-2798876922
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello, I'm the author of #342330. I don't really mind which one we go with, but it feels a bit wasteful to reach for an noop function to use `collect'` (although implementing `mapAttrsToListRecursiveCond` in terms of `collect'` is probably much more wasteful with regards to list allocation). I'd be happy to have this one merged first though, and then rather optimize later.

Agreed. I also expect an implementation of `collect'` based on `mapAttrsToListRecursiveCond` to be more efficient than the other way around.

Perhaps we can just measure if an independent implementation of `collect'` is worth the few extra lines of code.

> > [...] which should be more efficient according to the Nix reference manual.
> 
> Just in case you didn't know, you can verify this by configuring nix with envvars such as `NIX_SHOW_STATS=1` and `NIX_COUNT_CALLS=1`

Thank you. I didn’t know about the `NIX_COUNT_CALLS` env var.
