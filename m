From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] sbcl: remove patches, enable checks, allow overriding
Date: Fri, 02 Feb 2024 18:36:19 +0000
Message-ID: <262107.c1924466552@nixpkgs.nixlore.dev>
In-Reply-To: <262107@nixpkgs.nixlore.dev>
References: <262107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262107#issuecomment-1924466552
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While fully reproducing ofborg checks is complicated, here it is just `nix-build './nixpkgs-pr-checkout' -A sbcl` that fails.

Interesting. Where is that `nixpkgs-pr-checkout` file?

> Can reproduce locally on x86_64-linux, would expect the same to happen with a stock NixOS VM. (I am using Nixpkgs kernel and Nixpkgs Nix with not that exotic of a configuration, so sandboxing should work the same).

Fascinating--I cannot repro using bare `nix-build -A sbcl`. It finds `env` just fine here on a relatively simple nixos VM. I do get a build error, but it's an unrelated failure in solist.pure.lisp (which doesn't happen on CI 🙄)

> A build does take a long time, indeed…
>
> (I wonder if ECL would be faster or slower)

Tangent: with `bootstrapLisp` being overridable you can do:
```
nix build --print-out-paths --no-link --impure --expr 'let realpkgs = import <nixpkgs> {}; devpkgs = import  ~/my/dev/nixpkgs {}; in devpkgs.sbcl.override { bootstrapLisp = "${realpkgs.sbcl}/bin/sbcl --disable-debugger --no-userinit --no-sysinit"; } '
```
Which is much faster.
