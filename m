From: "jsw08" <jsw08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_gale_1.3.1_=E2=86=92_1.4.2?=
Date: Sun, 09 Mar 2025 14:10:34 +0000
Message-ID: <388438.c2708875934@nixpkgs.nixlore.dev>
In-Reply-To: <388438@nixpkgs.nixlore.dev>
References: <388438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388438#issuecomment-2708875934
X-GitHub-Login: jsw08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This overlay works for me, except that icons aren't visible for some reason. But that could also be caused by stylix.

```nix
    nixpkgs.overlays = [
      (final: prev: let
        version = "1.4.2";
        hash = "sha256-xe0qlbtt06CUK8bXyaGDtCcHOXpSnkbuvcxaDJjeS/c=";
        npmHash = "sha256-/+NhlQydGS6+2jEjpbwycwKplVo/++wcdPiBNY3R3FI=";
        cargoHash = "sha256-VwzGbm34t7mg9ndmTkht6Ho32NQ+6uxuPTKi3+VrhYo=";
      in {
        gale = prev.gale.overrideAttrs (new: old: {
          src = prev.fetchFromGitHub {
            inherit version hash;
            owner = "Kesomannen";
            repo = "gale";
            rev = "1.4.2";
          };
          npmDeps = prev.fetchNpmDeps {
            hash = npmHash;
            name = "${new.pname}-${new.version}-npm-deps";
            inherit (new) src;
          };
          cargoDeps = prev.rustPlatform.fetchCargoVendor {
            inherit
              (new)
              pname
              version
              src
              cargoRoot
              ;
            hash = cargoHash;
          };
        });
      })
    ];
```
