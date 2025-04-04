From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: add mapAttrsToListRecursive(Cond) function
Date: Fri, 04 Apr 2025 14:14:14 +0000
Message-ID: <395160.c2778849421@nixpkgs.nixlore.dev>
In-Reply-To: <395160@nixpkgs.nixlore.dev>
References: <395160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395160#issuecomment-2778849421
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like #342330 is bit of a duplicate of this. This PR also has some `f` to apply to the returned value. And there is a slight difference in the recursion flow.

If I understand correctly, one could implement the proposed `collect'` function based on `mapAttrsToListRecursiveCond`:

```nix
collect' = pred: set: mapAttrsToListRecursiveCond (path: set: !(pred path set)) (path: value: { inherit path value; }) set;
```

Using `concatMap` instead of a combination of `concatLists` + `mapAttrsToList` (which uses `map` internally) might however be more efficient.
