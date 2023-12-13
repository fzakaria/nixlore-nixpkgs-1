From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: Use bespoke type checking
Date: Wed, 13 Dec 2023 21:39:36 +0000
Message-ID: <273935.c1854741373@nixpkgs.nixlore.dev>
In-Reply-To: <273935@nixpkgs.nixlore.dev>
References: <273935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273935#issuecomment-1854741373
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Good thing these checks were off by default.
>
> I suspect we'll want to keep them off by default, but what's the performance loss of enabling checks, with this PR?

I ran the numbers on the overhead of `checkMeta = true` after this PR:

Performance deltas in percent comparing `checkMeta = true` to `checkMeta = false`.
``` json
{
  "cpuTime": -8.944505920796743,
  "envs": {
    "bytes": -7.666594079213567,
    "elements": -6.213269713964095,
    "number": -8.684306618052958
  },
  "gc": {
    "heapSize": -7.122003986862282,
    "totalBytes": -3.077962182592728
  },
  "list": {
    "bytes": -0.9441081113695446,
    "concats": -0.05202889011270884,
    "elements": -0.9441081113695446
  },
  "nrAvoided": -7.925363737034942,
  "nrFunctionCalls": -9.244428476735564,
  "nrLookups": -4.37264879220136,
  "nrOpUpdateValuesCopied": -0.0593690080884528,
  "nrOpUpdates": -0.030386631784779183,
  "nrPrimOpCalls": -17.34110259872277,
  "nrThunks": -3.972594962074794,
  "sets": {
    "bytes": -0.13406614190063237,
    "elements": -0.128016009634365,
    "number": -0.2329881140299932
  },
  "sizes": {
    "Attr": 0.0,
    "Bindings": 0.0,
    "Env": 0.0,
    "Value": 0.0
  },
  "symbols": {
    "bytes": -0.0006364507143814535,
    "number": -0.0012471004913550132
  },
  "values": {
    "bytes": -3.3347500916452617,
    "number": -3.3347500916452475
  }
}
```
- `checkMeta = false`
``` json
{
  "cpuTime": 641.2516479492188,
  "envs": {
    "bytes": 18012960072,
    "elements": 941940635,
    "number": 654839687
  },
  "gc": {
    "heapSize": 49446887424,
    "totalBytes": 106000972848
  },
  "list": {
    "bytes": 2542967952,
    "concats": 55338509,
    "elements": 317870994
  },
  "nrAvoided": 800921767,
  "nrFunctionCalls": 610322643,
  "nrLookups": 317217530,
  "nrOpUpdateValuesCopied": 1525159574,
  "nrOpUpdates": 71032681,
  "nrPrimOpCalls": 303927522,
  "nrThunks": 861588432,
  "sets": {
    "bytes": 33745374416,
    "elements": 1987647838,
    "number": 121438063
  },
  "sizes": {
    "Attr": 16,
    "Bindings": 16,
    "Env": 16,
    "Value": 24
  },
  "symbols": {
    "bytes": 2199685,
    "number": 160370
  },
  "values": {
    "bytes": 27011663736,
    "number": 1125485989
  }
}
```
- `checkMeta = true`
``` json
{
  "cpuTime": 704.24267578125,
  "envs": {
    "bytes": 19508605680,
    "elements": 1004343186,
    "number": 717116262
  },
  "gc": {
    "heapSize": 53238538240,
    "totalBytes": 109367255616
  },
  "list": {
    "bytes": 2567205144,
    "concats": 55367316,
    "elements": 320900643
  },
  "nrAvoided": 869861451,
  "nrFunctionCalls": 672490551,
  "nrLookups": 331722594,
  "nrOpUpdateValuesCopied": 1526065584,
  "nrOpUpdates": 71054272,
  "nrPrimOpCalls": 367688817,
  "nrThunks": 897231818,
  "sets": {
    "bytes": 33790676272,
    "elements": 1990195607,
    "number": 121721660
  },
  "sizes": {
    "Attr": 16,
    "Bindings": 16,
    "Env": 16,
    "Value": 24
  },
  "symbols": {
    "bytes": 2199699,
    "number": 160372
  },
  "values": {
    "bytes": 27943509960,
    "number": 1164312915
  }
}
```
