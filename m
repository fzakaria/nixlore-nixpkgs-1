From: "bmrips" <bmrips@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pre-commit leaking dependencies in PATH and PYTHONPATH
Date: Mon, 03 Mar 2025 08:51:39 +0000
Message-ID: <369860.c2693661465@nixpkgs.nixlore.dev>
In-Reply-To: <369860@nixpkgs.nixlore.dev>
References: <369860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369860#issuecomment-2693661465
X-GitHub-Login: bmrips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The challenge with pre-commit is that it's like an application when you run it from the CLI, but it assumes that it's available like a library for its built-in hooks. So if you fix it in one mode, you break it in the other. That's why [#306444](https://github.com/NixOS/nixpkgs/pull/306444) reverted [#235123](https://github.com/NixOS/nixpkgs/pull/235123). It restored like-a-library mode at the expense of like-an-application mode.

What do you think of setting `$PYTHONPATH` through a wrapper like in the following overlay:
```nix
final: prev:

{
  pre-commit = prev.pre-commit.overridePythonAttrs (
    prevAttrs:
    with final.python3Packages;
    let
      depsPath = makePythonPath prevAttrs.propagatedBuildInputs;
    in
    {
      # Propagating dependencies leaks them through $PYTHONPATH which causes issues
      # when used in nix-shell. Instead, set $PYTHONPATH only for pre-commit by
      # creating a wrapper.
      postFixup = "rm $out/nix-support/propagated-build-inputs";
      makeWrapperArgs = (prevAttrs.makeWrapperArgs or [ ]) ++ [
        "--prefix PYTHONPATH : ${depsPath}"
        "--prefix PYTHONPATH : $out/${python.sitePackages}"
      ];
    }
  );
}
```

I installed it on my nixos machine, and it achieves what we are looking for: pre-commit is aware of its internal meta hooks due to the wrapper, while not leaking `$PYTHONPATH`. I checked the latter by `nix shell nixpkgs#pre-commit nixpkgs#python3* -c python --version` which outputs `Python 3.*`.
