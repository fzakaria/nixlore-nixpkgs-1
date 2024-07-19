From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PYTHONPATH is empty when derivation only contains one instance of python
Date: Fri, 19 Jul 2024 05:42:04 +0000
Message-ID: <324640.c2238241484@nixpkgs.nixlore.dev>
In-Reply-To: <324640@nixpkgs.nixlore.dev>
References: <324640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324640#issuecomment-2238241484
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The main issue is that building a dev environment with mkShell will either set the PYTHONPATH variable (if there are multiple pythons), or will leave it empty (if there is only one python).

This is a bit of a misunderstanding of what's happening here.
`mkShell` isn't aware of whether an input is a Python interpreter or not.
What you're hitting is caused by how dependency propagation & setup hooks work.

This:
 ``` nix

        pythonEnv = pkgs.python3.withPackages (ps:
          with ps; [
            lxml
          ]);
```
returns a "closed" environment. No propagation of Python inputs happen from this derivation on.

However, when you add `grc`, that is the bare return of `buildPythonPackage`, a Python build _with_ propagated dependencies, meaning you get the every propagated build inputs setup hook, and therefore a `$PYTHONPATH`.

This dependency propagation is a long standing source of issues.
I'm trying to fix the root cause in https://github.com/NixOS/nixpkgs/issues/272178.
