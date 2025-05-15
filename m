From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Thu, 15 May 2025 14:23:02 +0000
Message-ID: <391544.c2884002377@nixpkgs.nixlore.dev>
In-Reply-To: <391544@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#issuecomment-2884002377
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That looks quite promising!
As for potentially integrating `check`, we might want to keep using it for definition-level checks, for `either`, I suppose, and do something similar there.
```nix
doDefsMatch =
  if t.check?useMergeV2 then
    t.merge.v2 { inherit loc defs }.headError != null
  else # it's an old style type or user did `t = t0 // { check = ...; }` for a v2 `t0`
    all t.check defs;
```

Maybe we should pass `t` as a "self" argument to such `v2` functions? That might open up some options to support those gnarly `//` modifications as needed.
