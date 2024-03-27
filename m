From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.getOptionalAttrs: init
Date: Wed, 27 Mar 2024 00:28:24 +0000
Message-ID: <269586.c2021706430@nixpkgs.nixlore.dev>
In-Reply-To: <269586@nixpkgs.nixlore.dev>
References: <269586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269586#issuecomment-2021706430
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, `nullAttrs` seems quite expensive, allocating another list and _n_ `nameValuePair` attrsets. I think I wrongly assumed `genAttrs` was a builtin.

Unfortunately, the builtins don't offer many ways to go from lists to attrsets.

Here's another possible implementation that uses single-attribute attrsets instead of `nameValuePair`s, but also `n` singleton lists. Those are represented quite efficiently, so although this is an odd solution, it might be competitive.

```nix
  getExistingAttrs = l: p:
    lib.zipAttrsWith
      (name: values: head values)
      (map
        (n: if p?${n} then { ${n} = p.${n}; } else { })
        l);
```

If we really want performance, we should probably do https://github.com/NixOS/nix/issues/9050 or make `genAttrs` into a builtin.
That function is hardly used within the library (or the module system therefore), so I'm not sure that we get a real-world gain from that; not until a use case like this becomes more prevalent in actual hot code.
