From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbqa: move to python3Packages.nbqa
Date: Sat, 21 Sep 2024 17:11:04 +0000
Message-ID: <343376.c2365256537@nixpkgs.nixlore.dev>
In-Reply-To: <343376@nixpkgs.nixlore.dev>
References: <343376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343376#issuecomment-2365256537
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda

> Can you show me proof that nbqa has a public Python API?

See the [Writing your own tool section](https://nbqa.readthedocs.io/en/latest/tutorial.html#writing-your-own-tool). It is still intended to be invoked via a CLI, but `nbqa` then attempts to run the user specified module/script via `{sys.executable} -m blah`. So while the two pieces of code don't import each other, they must be installed into the same python environment.

P.S. I don't think that the lack of documentation for a public API is evidence that other modules/packages can't import `nbqa`. For example, `pip` **explicitly** says that their API is not public and subject to change, and yet people still `import pip` and `nixpkgs` still packages `pip` as a module. As Guido once said, "We're all consenting adults here". But that's just my personal opinion.

---

@natsukium

> In general, python modules require more maintenance effort than applications. They need to support multiple python versions

I think, upstream `nbqa` [supports all python versions `>=3.8`](https://github.com/nbQA-dev/nbQA/blob/07400b0241de426094438b7c4cd1cc6bc777fe04/setup.cfg#L36) and if there are ever problems with some particular python version, couldn't we just mark it as broken for that particular version while upstream figures stuff out?

> If you need easy access to `optional-dependencies`, just add something like `withXXX` as an argument like others.

It's possible, that this is an XY problem on my part. Can you give a concrete example? If I currently have
```nix
environment.systemPackages = let
  myPython = pkgs.python3;

  myPythonEnv = myPython.withPackages (pyPkgs: [
    pyPkgs.isort
    pyPkgs.black
    # ... lots of other packages

    pkgs.nbqa # <- this doesn't work (nbqa: command not found)
  ]);

in [ myPythonEnv ];
```
how would I add `nbqa` into this environment? My understanding is that you can only add a python package to the environment of the specific derivation that was used to build it (hence the whole `withPackages` pattern), so adding `pkgs.nbqa` doesn't work in this case.

A slightly more complex version of the same question would be how to do the same, but with
```nix
myPython = pkgs.python310.override {
  enableOptimizations = true;
  reproducibleBuild = false;
  self = myPython;
};
```
