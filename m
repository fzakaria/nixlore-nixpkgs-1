From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/types.nix: implement getSubOptions for either
Date: Wed, 10 Sep 2025 07:34:39 +0000
Message-ID: <422272.r3204844580@nixpkgs.nixlore.dev>
In-Reply-To: <422272@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272#pullrequestreview-3204844580
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After looking into this for a short bit i am not sure if implementing `getSubOptions` for either is the right approach to solve the documentation problem. `getSubOptions` is only meant to documentation to automatically traverse options and types via `optionAttrSetToDocList´ with either (and derived types such as oneOf) it is possible to create recursive types. 

In case of those reursive types there is no formally correct way to stop / break on a certain point. Thats why we didn't implement `getSubOptions` historically i think.

Even before this PR either was already broken on recursive types - take this simple recursive type for example:

```nix
  simpleJson = types.oneOf [  # renders into a tree of either
    types.str
    (types.attrsOf simpleJson)
    (types.listOf simpleJson)
  ];

#... a module 
{
  options.foo = mkOption {
    type = simpleJson;
  };
}
```

This would fail to produce docs, because either has a recursive description, which would yield an infinitely long string in this case.

The actual JSON type solves this by overriding the description (this is also not ideal):

```nix
          valueType =
            nullOr (oneOf [
              #...
            ])
            // {
              description = "JSON value";
            };
```

We could maybe think about other solutions such as providing documentation hints, instead of trying to smartly recurse an infinite structure.

Some ideas how to solve this problem: Add something like a `docsModel` / `docsType` which requires to be finite and is provided through the interface while creating the type?
