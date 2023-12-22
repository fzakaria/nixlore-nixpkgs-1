From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Various eval fixes with `allowAliases = false`
Date: Fri, 22 Dec 2023 21:57:22 +0000
Message-ID: <276112.c1868094158@nixpkgs.nixlore.dev>
In-Reply-To: <276112@nixpkgs.nixlore.dev>
References: <276112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276112#issuecomment-1868094158
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I guess it's to expensive to check this on every PR?

It's actually very cheap, under 10 seconds on my machine! Here's how to see all failing attributes on `x86_64-linux`:

```
❯ nix repl lib
warning: future versions of Nix will require using `--file` to load a file
Welcome to Nix 2.18.1. Type :? for help.

Loading installable ''...
Added 422 variables.
nix-repl> attrNames (filterAttrs (name: value: ! (builtins.tryEval value).success) (import ./. { config.allowAliases = false; system = "x86_64-linux"; }))
[ "AAAAAASomeThingsFailToEvaluate" "androidsdk_9_0" "gams" "gccWithoutTargetLibc" "libcCross" "mathematica10" "mathematica11" "mathematica9" "neoload" "pkgsx86_64Darwin" "sc2-headless" "yabai" ]
```

There's not a lot left, and a bunch will also be fixed with https://github.com/NixOS/nixpkgs/pull/276120.

However, having taken a look at the rest of these, there are some kind of tricky cases which I'm not sure yet how to handle. Furthermore, the list is much longer if you use e.g. `x86_64-darwin` instead, or even some obscure platform. Then the question is whether this should be checked for all platforms somehow. And then there's also cross compilation, which probably has a ton more failures.

So overall, this PR is just a small step in the bigger picture :)
