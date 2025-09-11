From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: add mapAttrsToListRecursive(Cond) function
Date: Thu, 11 Sep 2025 09:57:54 +0000
Message-ID: <395160.c3279637914@nixpkgs.nixlore.dev>
In-Reply-To: <395160@nixpkgs.nixlore.dev>
References: <395160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395160#issuecomment-3279637914
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, that's why I'm wondering about renaming. I was under the impression that this PR would superseed #342330, but I'm not able to achieve what I'm trying to do with this implementation. Considering that making the change would still let you be able to achieve the normal map cond, I was hoping we could change it. 

You should be able to do:

```nix
lib.mapAttrsToListRecursiveCond
  (path: _value: !(lib.elem (lib.last path) [ "i-want-this-one" "i-want-this-one-too" "i-dont-want-this-one" ]))
  (path: value: { inherit path value; })
  input
```

Then do a second pass with `filter`, which is probably okay depending on the data.

This function seems to map any primitive leafs, independently of the `pred`.
Maybe we can still push `collect'` as an inverse of this function and try to unify them via  #342330 

> Alternatively, implement `mapAttrsToListRecursiveCond` in terms of `collect'`.

This shouldn't be possible currently right? Because `collect'` doesn't have 2 independent functions for collecting and mapping and its `pred` doesn't take the path as argument. We should try to make them equal first.

While i think `map` is mostly for performance, so we don't need to make a second pass over the list.
We could also add another argument later `filter` that independently controls whether to *include* the leaf element, but its a tradeoff of having an extra argument, that might not be needed. (depends on your data probably)

With the status quo, after @wolfgangwalther did the merge, i would try to use it as is.
Though i am also not super happy with the name and would probably rather like to rename this in the future. That's always possible.

@h7x4 Could you probably try what is necessary to implement this in terms of collect' ?
I think that `collect' (v: !isAttrs v || !pred v) attrs` should be equivalent to `mapAttrsToListRecursiveCond pred id attrs` (without path) (correct me if i am wrong)
