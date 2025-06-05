From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/types: init types.setWith
Date: Thu, 05 Jun 2025 13:33:50 +0000
Message-ID: <413162.c2944368556@nixpkgs.nixlore.dev>
In-Reply-To: <413162@nixpkgs.nixlore.dev>
References: <413162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413162#issuecomment-2944368556
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Me and @hsjobeki looked into this today.

We believe a design as follows can accommodate both this use case and the one from https://github.com/NixOS/nixpkgs/pull/407575 (ping @roberth @ElvishJerricco):

```nix
types.setWith {
  # Type of elements
  elemType :: OptionType,
  # A function to turn an element into a unique string, duplicates will get merged
  toKey :: Elem -> String,
}
```

Along with the following function:
```
# Removes a list of elements from a set with a priority slightly higher than the default
lib.setRemove :: List Elem -> RemoveOperation
```

The details are a bit tricky, but for a type like this:
```nix
types.setWith {
  elemType = types.int;
  toKey = toString;
}
```

It should allow these inputs:
```nix
value = [ 1 2 ]
value = lib.setRemove [ 2 3 ]
```

which internally does deduplication/removal based on the value returned from `toKey`, resulting in:
```nix
[ 1 ]
```

But it could also be used for submodules and overriding, e.g. with a type like this:
```nix
types.setWith {
  elemType = types.submodule {
    option.key = lib.mkOption { type = types.str; };
    option.foo = lib.mkOption { type = types.str; default = "foo"; };
  };
  toKey = elem: elem.key;
}
```

Which would allow these inputs:
```nix
value = [
  { key = "a"; }
  { key = "b"; foo = "fob"; }
];
# Override
value = [
  { key = "a"; foo = "bar" }
]
# Remove
value = lib.setRemove [
  { key = "b"; }
]
```

This should be able to satisfy both this use-case and @ElvishJerricco's from https://github.com/NixOS/nixpkgs/pull/375975/files (cc @roberth).
