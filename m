From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module system `types.attrTag` does not have declaration info in `options`
Date: Wed, 10 Apr 2024 11:04:20 +0000
Message-ID: <303082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303082
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A minor problem I discovered is that options within submodules within tags don't have declaration position information, here's a reproducer:

```nix
# test.nix
with import ./lib;

let
  result = evalModules {
    modules = [
      ({ lib, ... }: {
        _file = "test.nix";
        options.tagged = lib.mkOption {
          description = "tagged";
          type = lib.types.attrTag {
            aTag = lib.mkOption {
              description = "atag";
              type = lib.types.submodule {
                options.foo = lib.mkOption {
                  description = "foo";
                  type = lib.types.int;
                };
              };
            };
          };
        };
      })
    ];
  };
in
optionAttrSetToDocList result.options
```

```
$ nix-instantiate --eval test.nix --strict --json | jq '.[] | select(.loc == [ "tagged", "aTag", "foo" ])'
{
  "declarations": [],
  "description": "foo",
  "internal": false,
  "loc": [
    "tagged",
    "aTag",
    "foo"
  ],
  "name": "tagged.aTag.foo",
  "readOnly": false,
  "type": "signed integer",
  "visible": true
}
```

_Originally posted by @infinisil in https://github.com/NixOS/nixpkgs/pull/284551#pullrequestreview-1961816244_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303082
