From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ruff missing python library
Date: Wed, 23 Oct 2024 05:50:35 +0000
Message-ID: <350608.c2430969305@nixpkgs.nixlore.dev>
In-Reply-To: <350608@nixpkgs.nixlore.dev>
References: <350608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350608#issuecomment-2430969305
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then it exists in the top-level `ruff` and `python312Packages.ruff`, `python311Packages.ruff` etc.
I think this can cause confusion, but more importantly, I don't know how to refer to the top-level one from the python namespace.
So I can't just reuse top-level's src like `inherit (ruff) src`.
```
# pkgs/development/python-modules/ruff/default.nix
{
   buildPythonPackage,
   ruff,
}:

buildPythonPackage rec {
  pname = "ruff";
  
  inherit (ruff) src;
}
```
Here that would cause infinite recursion.

We could name the python package something else, but what would be that name then?
We could also just bring in `pkgs` and use `pkgs.ruff` to access the top-level, I guess.
