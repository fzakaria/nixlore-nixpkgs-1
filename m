From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: (again, after pynose removal) error: nose-1.3.7 not supported for interpreter python3.12
Date: Sat, 13 Jul 2024 15:01:51 +0000
Message-ID: <326323.c2226943264@nixpkgs.nixlore.dev>
In-Reply-To: <326323@nixpkgs.nixlore.dev>
References: <326323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326323#issuecomment-2226943264
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to try it temporarily, you can use an overlay. Here's a quick'n'dirty overlay that should work:

```nix
      nixpkgs.overlays = [
        (final: prev: {
          python312 = prev.python312.override {
            packageOverrides = finalPkgs: prevPkgs: {
              nose = prevPkgs.nose.overrideAttrs {
                patches = [
                  (final.fetchpatch2 {
                    url = "https://github.com/NixOS/nixpkgs/raw/599e471d78801f95ccd2c424a37e76ce177e50b9/pkgs/development/python-modules/nose/0001-nose-python-3.12-fixes.patch";
                    hash = "sha256-aePOvO5+TJL4JzXywc7rEiYRzfdObSI9fg9Cfrp+e2o=";
                  })
                ];
              };
            };
          };
          python312Packages = final.python312.pkgs;
        })
      ];
```
