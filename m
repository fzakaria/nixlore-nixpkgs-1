From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.meta.licensesSpdx: mapping from SPDX ID to compatible licenses
Date: Wed, 14 Aug 2024 22:35:03 +0000
Message-ID: <333953.c2290034798@nixpkgs.nixlore.dev>
In-Reply-To: <333953@nixpkgs.nixlore.dev>
References: <333953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333953#issuecomment-2290034798
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we could go back in time, I might prefer `lib.licenses-spdx` over the function.
> 
> @infinisil Is there an idiomatic approach in Nixpkgs when referencing an attribute set mapping?

Honestly I think they both have their uses. What do you think about changing this to something like `lib.meta.spdxLicenses` and basing the `getLicenseFromSpdx{,Or}` functions on it?

---

I doubt it really matters for a function like this (simple task; so few licenses; and afaik the thunk should be cached anyway).... but does the implementation matter much? I'm not sure which of the two implementations are more performant here — and regardless it seems like premature optimization, but nix isn't exactly known to be performant, so better safe than sorry?

```nix
# getLicenseFromSpdxIdOr
lib.mapAttrs
  (id: ls: assert lib.length ls == 1; builtins.head ls)
  # why the groupBy? when would there be duplicate licenses? (if this is a general concern, maybe it should be added as an assert to licenses itself?)
  (lib.groupBy
    (l: lib.toLower l.spdxId)
    (lib.filter (l: l ? spdxId)
      (lib.attrValues lib.licenses)))

# this PR
lib.attrsets.mapAttrs'
  (_key: license: {
    name = license.spdxId;
    value = license;
  })
  (lib.attrsets.filterAttrs (_key: license: license ? spdxId) lib.licenses)
```

---

Regardless, I'll rework this PR to what I mentioned, if anything just to experiment a bit! :)
