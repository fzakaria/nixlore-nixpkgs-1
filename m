From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Thu, 15 May 2025 13:51:56 +0000
Message-ID: <391544.c2883895653@nixpkgs.nixlore.dev>
In-Reply-To: <391544@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#issuecomment-2883895653
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a call with @hsjobeki, here's an alternative that I believe should work (won't break `// { merge = ...; }`, while also not breaking backwards compat):

```nix
# Merge function of types
merge = {
  __functor = self: loc: defs: value;
  # New behavior, gets removed with `// { merge = ...; }`
  v2 = { loc, defs }: { inherit value valueMeta; };
};

# Calling the merge function
result =
  if merge ? v2 then
    (merge.v2 { inherit loc defs; }).value
  else
    merge loc defs;
```

This way the new interface only gets used if both the caller and callee support it, otherwise it falls back to the old one.
