From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: inkscape-extensions.silhouette
Date: Tue, 20 Aug 2024 07:44:54 +0000
Message-ID: <336014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336014
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce + Build log

nix build nixpkgs/c833fea0fcbececc294ebac1766a966874d15214#inkscape-extensions.silhouette -L
```
$ nix build nixpkgs/c833fea0fcbececc294ebac1766a966874d15214#inkscape-extensions.silhouette -L
error:
       … while evaluating the attribute 'drvPath'
         at /nix/store/flhwyqfp7g4mpmh0q27vd78qrn39xrkq-source/lib/customisation.nix:365:7:
          364|     in commonAttrs // {
          365|       drvPath = assert condition; drv.drvPath;
             |       ^
          366|       outPath = assert condition; drv.outPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: wxpython-4.2.1 not supported for interpreter python3.12
```
### Additional context

I'm the maintainer of this package, I'm just filing this for observability.

I'd like to fix this by pushing https://github.com/NixOS/nixpkgs/pull/326142 over the finish line. (If that's not feasible, then we can downgrade `inkscape-extensions.silhouette` to use Python 3.11.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/336014
