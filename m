From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Remove top level `with lib;` and `with import ...` in `pkgs/top-level/`
Date: Mon, 11 Mar 2024 23:48:48 +0000
Message-ID: <293835.c1989651903@nixpkgs.nixlore.dev>
In-Reply-To: <293835@nixpkgs.nixlore.dev>
References: <293835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293835#issuecomment-1989651903
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As I read the file, usually from top to bottom, it's a statement that "in this house we use the following things".

This is a valid argument for slurping code, but fails for reviewing code, where you usually get tiny slices with little context. Such code style decisions have to make a trade-off between use cases. And we'd have to figure out how first-time readers interact with the code. If you're fixing a bug, chances are you'll grep yourself into the middle of a large file rather than reading a library top to bottom.

Again, maybe I'm overthinking it, because simply stating the origin of symbols is already a huge improvement, and the rest may not matter by far as much.



> > I'd strongly advise against unconditional eta-reduction
> 
> Could you say more about what that looks like?

One may be tempted to eta-reduce something like this:

```nix
{ g, h }:
let
  f = name: value: g (h name) value;
in
attrs: builtins.mapAttrs f attrs
```

to something like this:

```nix
{ g, h }:
let
  f = name: g (h name);
in
builtins.mapAttrs f
```

But especially when attribute names and values have domain-specific meaning and you'd give them relevant symbol names, the second version makes that additional information disappear, which would otherwise have helped understanding both the purpose and the structure of the code. Without type annotations or *somehow just knowing* that `mapAttrs` takes two arguments, it's not even clear whether the result is a function or a value.

But that was an irrelevant aside for the `with` and `let ... inherit` problem.
