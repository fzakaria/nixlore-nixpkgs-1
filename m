From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/types.nix: implement getSubOptions for either
Date: Wed, 22 Oct 2025 16:09:50 +0000
Message-ID: <422272.c3433174589@nixpkgs.nixlore.dev>
In-Reply-To: <422272@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272#issuecomment-3433174589
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What i meant with `docsModel / docsType`.

Something along these lines:

```nix
# New type, or other solution that allows for user defined and formally correct abort criteria
recursiveJson = types.namedUnion "json" [
  types.str
  types.number
  (types.attrsOf (types.typePlug recursiveJson))  # Explicit recursion marker; docs generation returns the name, instead of the type
  (types.listOf (types.typePlug recursiveJson))   # Explicit recursion marker
];
```

This is just an idea; and is probably the other extreme, forcing Users to control their own recursive types, because the cannot safely be traversed.

For this PR, i would probably expect to add some tests, to ensure we don't cause downstream breakages.
Before going ahead i'd still like to ask @infinisil  or @roberth as they are working much longer with the module system than me about their opinion on this pr.
