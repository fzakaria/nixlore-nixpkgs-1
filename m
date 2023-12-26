From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chain python.withPackages calls
Date: Tue, 26 Dec 2023 22:25:17 +0000
Message-ID: <276983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276983
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I've got 2 scenarii where I would like the user to chain `python3.withPackages(a).withPackages(b)`, i.e.. append to the list of packages passed to withPackages.
1. for neovim, I would like the user to be able to add new packages via `neovim.overrideAttrs(oa: { python3Env = oa.python3Env.withPackages(p: p.newPkg); }`
2. in jupyter, I would also like to be able to autoadd the `ipykernel` module.

I dont think it's possible currently ?

Solutions I could think of:
1. convert for instance the neovim wrapper's `python3Env` parameter `python3PackagesFn` of the form `ps: [ ps.numpy ]` etc. It's then possible to add packages to the list after the fact `python3PackagesFn2 = ps: python3PackagesFn ps ++ [ ps.pandas ]` for instance. Problem is we might lose the ability to set the python3 interpreter.
2. Might be convoluted but why not leverage structuredAttrs to expose the function `p: [p.numpy]` in `withPackages` definition such that one can do what I described in solution 1:
```
withPackages = stdenv.mkDerivation (
__structuredAttrs = true;
pkgsFn = 
);

pyEnv = python3.withPackages (p: [ p.numpy ]);
# I can now extend it
pyEnv2 = pyEnv.overrideAttrs(oa: {
   pkgsFn = ps:  [ ps.pandas ] ++ oa.pkgsFn;
});
````

@FRidh as python's maintainer.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/276983
