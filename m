From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add `types.attrTag`
Date: Tue, 26 Mar 2024 23:36:47 +0000
Message-ID: <284551.r1961816244@nixpkgs.nixlore.dev>
In-Reply-To: <284551@nixpkgs.nixlore.dev>
References: <284551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284551#pullrequestreview-1961816244
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Overall this is looking pretty good!

I think what's missing is a convenient way to use the resulting values. This works, but has a lot of boilerplate:

```nix
value:
let
  tag = lib.head (lib.attrNames value);
  tagValue = value.${tag};
in
{
  tag1 = "Tag1: ${tagValue}";
  tag2 = "Tag2: ${tagValue}";
}.${tag} or (throw "nope")
```

It seems sensible to introduce something like this:

```nix
value:
lib.matchAttrTag value fallback {
  tag1 = tagValue: "Tag1: ${tagValue}";
  tag2 = tagValue: "Tag2: ${tagValue}";
}
```

---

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
