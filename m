From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scripts/update: Set nix-update-script by default
Date: Sat, 06 Jul 2024 17:19:52 +0000
Message-ID: <325074.c2211824267@nixpkgs.nixlore.dev>
In-Reply-To: <325074@nixpkgs.nixlore.dev>
References: <325074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325074#issuecomment-2211824267
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just want to preface my comment with this: I'm opening this PR not to have it immediately merged, but just to get a discussion going.

A pull request is oriented to a merge, not to a discussion. But OK.

>     * `nix-update-script` works for a lot of packages, and if there's a package it doesn't work for, it's probably worth making an issue so it _can_ be supported.
>       
>       * There's minimal harm to a non-functional update script. The auto update fails, and that's it.

_Famous last words_

A failure creeping an already massive package database?

> 
>     * It feels redundant having to include `passthru.updateScript = nix-update-script { };` in every package I upstream, and I imagine that others might feel the same way

Why does it feel redundant?

> 
>     * The documentation for `passthru.updateScript` is not easily discover-able to new contributors

You are trying to fix a failure of documentation by burying this poorly documented feature in all packages?

As an example, Just do a small research about splicing and explain like I am five why `python3.pkgs.pygame` is different from `python3Packages.pygame`.
 
> 
> 
> Basically, much of the same rationale that would apply for #178468 or any other non-trivial change to default values.

Your comparison could not be more unconvincing.

Globally setting strictDeps as true deals directly with the core task of Nixpkgs, namely, building software. 
Especially, cross-aware building environments.

It requires a huge refactor,  since many softwares packaged by Nixpkgs are not built with cross-compilation in mind - including some Nixpkgs dark corners, ironically -, and setting strictDeps shows many of those cockroaches (to quote @\Aleksanaa).

But, setting an out-of-tree updater script? Why?
Just to save less than 700 (the files I have  found by rg) * 50 (the size of line including it) = 35000 bytes in a 380M repo and [slowing down Nixpkgs even more](https://github.com/NixOS/nixpkgs/issues/320528)?

----------

> > What does nix-update-script { } do?
> 
> It's this, but upstreamed to nixpkgs: https://github.com/Mic92/nix-update/

Hum, nice. Injecting a third party project in all expressions and packages, [what could go wrong](https://cve.mitre.org/)?

- What if tomorrow [the repo disappear](https://github.com/samueldr/nix-top)?
- What if they change the implementation to an otherwise badly supported framework?
  - Or maybe worse, they do not update the framework [despite it being deprecated and insecure](https://developer.palemoon.org/build/linux/)?
- What if their repo is [social-hacked](https://gist.github.com/thesamesam/223949d5a074ebc3dce9ee78baad9e27)?

Oh, _the auto update fails, and that's it._ Never mind.
