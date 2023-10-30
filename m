From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: expose `lib.cli` namespace to `lib`
Date: Mon, 30 Oct 2023 21:15:34 +0000
Message-ID: <263969.c1786057837@nixpkgs.nixlore.dev>
In-Reply-To: <263969@nixpkgs.nixlore.dev>
References: <263969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263969#issuecomment-1786057837
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A name like `toGNUCommandLine` might seem specific enough that this shouldn't be a problem, but another feature of having "sublibraries" like this is that we can redesign parts of the library without breaking everything that depends on it. If we have reasons to write a `cli2` or `shellargs` sublibrary, those will be on the same level as `cli`. Unlike, say, `lists` it has quite some design freedom.
I also don't believe the syntax is a problem, so I agree with @infinisil.

```nix
let
  inherit (lib) attrNames;
  inherit (lib.cli) toGNUCommandLine;
```

or if `with` is your thing (not me):

```nix
with lib;
with lib.cli;
```

or if you like the "single with" rule:

```nix
with lib // lib.cli;
```
