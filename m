From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.ray: 2.38.0 -> 2.39.0
Date: Sat, 23 Nov 2024 19:36:12 +0000
Message-ID: <357548.c2495631937@nixpkgs.nixlore.dev>
In-Reply-To: <357548@nixpkgs.nixlore.dev>
References: <357548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357548#issuecomment-2495631937
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4dc27d25a7e5661de4281993eeeef23fba56f1ec removed `tune-deps` optional dependency. As a result `python3Packages.transformers.optional-dependencies.ray` fails the eval on `master` as:

```
$ nix build --no-link -f. python3Packages.transformers.optional-dependencies.ray
error:
       … while evaluating the attribute 'optional-dependencies.tune-deps'
         at pkgs/development/interpreters/python/mk-python-derivation.nix:320:15:
          319|     // optionalAttrs (optional-dependencies != {}) {
          320|       inherit optional-dependencies;
             |               ^
          321|     }

       error: attribute 'tune-deps' missing
       at pkgs/development/python-modules/transformers/default.nix:157:24:
          156|       optuna = [ optuna ];
          157|       ray = [ ray ] ++ ray.optional-dependencies.tune-deps;
             |                        ^
          158|       # sigopt = [ sigopt ];
```
