From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: Use bespoke type checking
Date: Wed, 13 Dec 2023 09:33:23 +0000
Message-ID: <273935.c1853564687@nixpkgs.nixlore.dev>
In-Reply-To: <273935@nixpkgs.nixlore.dev>
References: <273935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273935#issuecomment-1853564687
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Performance deltas in percent with `checkMeta = true`:
``` json
{
  "cpuTime": -37.616098264488,
  "envs": {
    "bytes": -60.48647877463932,
    "elements": -58.70869721305459,
    "number": -61.640492652489094
  },
  "gc": {
    "heapSize": -13.504585796123479,
    "totalBytes": -47.230913237101554
  },
  "list": {
    "bytes": -46.429331283519076,
    "concats": -1.955389471033186,
    "elements": -46.429331283519076
  },
  "nrAvoided": -56.492678214267194,
  "nrFunctionCalls": -60.23075973485585,
  "nrLookups": -70.16279883133012,
  "nrOpUpdateValuesCopied": -0.0003359492599912528,
  "nrOpUpdates": -0.009558341420273564,
  "nrPrimOpCalls": -56.55747152917036,
  "nrThunks": -58.26076383934929,
  "sets": {
    "bytes": -25.267461404168813,
    "elements": -20.308650382976552,
    "number": -62.95486381264912
  },
  "sizes": {
    "Attr": 0.0,
    "Bindings": 0.0,
    "Env": 0.0,
    "Value": 0.0
  },
  "symbols": {
    "bytes": 0.0,
    "number": 0.0
  },
  "values": {
    "bytes": -55.43333546966257,
    "number": -55.43333546966257
  }
}
```

- before
``` json
{
  "cpuTime": 1077.489013671875,
  "envs": {
    "bytes": 49689445008,
    "elements": 2444846098,
    "number": 1883167264
  },
  "gc": {
    "heapSize": 57147367424,
    "totalBytes": 207745890128
  },
  "list": {
    "bytes": 4860777344,
    "concats": 56454789,
    "elements": 607597168
  },
  "nrAvoided": 2000169294,
  "nrFunctionCalls": 1704271589,
  "nrLookups": 1213447900,
  "nrOpUpdateValuesCopied": 1525527992,
  "nrOpUpdates": 71037429,
  "nrPrimOpCalls": 849863362,
  "nrThunks": 2155122280,
  "sets": {
    "bytes": 45198154992,
    "elements": 2496413102,
    "number": 328471585
  },
  "sizes": {
    "Attr": 16,
    "Bindings": 16,
    "Env": 16,
    "Value": 24
  },
  "symbols": {
    "bytes": 2199594,
    "number": 160362
  },
  "values": {
    "bytes": 62812041168,
    "number": 2617168382
  }
}
```

- after
``` json
{
  "cpuTime": 672.1796875,
  "envs": {
    "bytes": 19634049400,
    "elements": 1009508805,
    "number": 722373685
  },
  "gc": {
    "heapSize": 49429852160,
    "totalBytes": 109625609008
  },
  "list": {
    "bytes": 2603950928,
    "concats": 55350878,
    "elements": 325493866
  },
  "nrAvoided": 870220091,
  "nrFunctionCalls": 677775863,
  "nrLookups": 362058891,
  "nrOpUpdateValuesCopied": 1525522867,
  "nrOpUpdates": 71030639,
  "nrPrimOpCalls": 369202133,
  "nrThunks": 899531578,
  "sets": {
    "bytes": 33777728624,
    "elements": 1989425293,
    "number": 121682746
  },
  "sizes": {
    "Attr": 16,
    "Bindings": 16,
    "Env": 16,
    "Value": 24
  },
  "symbols": {
    "bytes": 2199594,
    "number": 160362
  },
  "values": {
    "bytes": 27993231672,
    "number": 1166384653
  }
}
```
