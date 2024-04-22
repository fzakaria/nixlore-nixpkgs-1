From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.trivial: rename NIX_ABORT_ON_WARN to NIXPKGS_ABORT_ON_WARN
Date: Mon, 22 Apr 2024 19:33:12 +0000
Message-ID: <306026.c2070774079@nixpkgs.nixlore.dev>
In-Reply-To: <306026@nixpkgs.nixlore.dev>
References: <306026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306026#issuecomment-2070774079
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While your reasoning makes sense, my original goal was to build this functionality into Nix.
I haven't followed through on that, because at the time, there wasn't a Nix team yet, and it proved really hard to get anything merged.
So my preferred way forward is to still build this into Nix.

1. Add `builtins.warn`, which logs at the correct Nix log level instead of just ANSI codes at "info" level.
2. Add a Nix config option `abort-on-warn` that defaults to the `NIX_ABORT_ON_WARN` value.
3. Change `lib.warn` to `builtins.warn or ...`, where the current implementation will serve as a good polyfill.

This PR would not prevent that from happening, but it would be messier, as users first have to learn to use `NIXPKGS_ABORT_ON_WARN`, and then switch back to `NIX_ABORT_ON_WARN` or `--abort-on-warn`. If we leave Nixpkgs as is, there's no need to learn anything.

Also there's an argument to be made that `lib` is fairly universal, and users might not perceive themselves as interacting with Nixpkgs when they need this behavior. For instance, they might be trying to solve a problem in a module system application like home-manager, which is not Nixpkgs.
