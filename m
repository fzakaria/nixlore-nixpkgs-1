From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.janeStreet: remove at 0.11 & more clean-up
Date: Sun, 21 Apr 2024 21:29:44 +0000
Message-ID: <302798.c2068206747@nixpkgs.nixlore.dev>
In-Reply-To: <302798@nixpkgs.nixlore.dev>
References: <302798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302798#issuecomment-2068206747
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like b37ea8df32fc3f02d3cf5acaafc758869dd4d9fd broke the eval of some attributes as missing files, like: 

```
$ nix build --no-link -f. ocamlPackages.janeStreet_0_9_0.async
error:
       … while evaluating the attribute 'janePackage'
         at pkgs/top-level/ocaml-packages.nix:836:9:
          835|       super = self // {
          836|         janePackage = callPackage ../development/ocaml-modules/janestreet/janePackage.nix {
             |         ^
          837|           defaultVersion = "0.9.0";

       … while evaluating a branch condition
         at lib/customisation.nix:263:8:
          262|
          263|     in if missingArgs == {}
             |        ^
          264|        then makeOverridable f allArgs

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: path 'pkgs/development/ocaml-modules/janestreet/janePackage.nix' does not exist
```

Note: it complains about missing `pkgs/development/ocaml-modules/janestreet/janePackage.nix` file deleted recently.
