From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] splice.nix: make `pkgs` `splicedPackages`
Date: Fri, 15 Nov 2024 11:25:49 +0000
Message-ID: <349316.c2478607271@nixpkgs.nixlore.dev>
In-Reply-To: <349316@nixpkgs.nixlore.dev>
References: <349316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349316#issuecomment-2478607271
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like a massive improvement, at no apparent cost.

Would it be possible to do the same to the overlay fixpoint, `final`?
I believe that solution would then also have the same effect on the `pkgs` attribute.

Currently in this PR:

```
nix-repl> p.hello?__spliced
false

nix-repl> p.pkgs.hello?__spliced
true

```
