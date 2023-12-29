From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/emacs: refactor
Date: Fri, 29 Dec 2023 03:37:39 +0000
Message-ID: <277327.c1871704338@nixpkgs.nixlore.dev>
In-Reply-To: <277327@nixpkgs.nixlore.dev>
References: <277327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277327#issuecomment-1871704338
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Performance for `nix-instantiate ./. -A emacs.pkgs`:

- after
``` json
{
  "cpuTime": 7.98197078704834,
  "envs": {
    "bytes": 164625520,
    "elements": 8767406,
    "number": 5905392
  },
  "gc": {
    "heapSize": 604692480,
    "totalBytes": 992489984
  },
  "list": {
    "bytes": 18738568,
    "concats": 366871,
    "elements": 2342321
  },
  "nrAvoided": 7851367,
  "nrFunctionCalls": 5514866,
  "nrLookups": 2662049,
  "nrOpUpdateValuesCopied": 13820801,
  "nrOpUpdates": 690327,
  "nrPrimOpCalls": 3131235,
  "nrThunks": 8040103,
  "sets": {
    "bytes": 302288768,
    "elements": 17785301,
    "number": 1107747
  },
  "sizes": {
    "Attr": 16,
    "Bindings": 16,
    "Env": 16,
    "Value": 24
  },
  "symbols": {
    "bytes": 841293,
    "number": 69997
  },
  "values": {
    "bytes": 233930232,
    "number": 9747093
  }
}
```

- before
``` json
{
  "cpuTime": 11.920316696166992,
  "envs": {
    "bytes": 269762520,
    "elements": 14378543,
    "number": 9670886
  },
  "gc": {
    "heapSize": 856350720,
    "totalBytes": 1499322720
  },
  "list": {
    "bytes": 30390232,
    "concats": 631613,
    "elements": 3798779
  },
  "nrAvoided": 13141639,
  "nrFunctionCalls": 9055602,
  "nrLookups": 4072330,
  "nrOpUpdateValuesCopied": 19889939,
  "nrOpUpdates": 1156698,
  "nrPrimOpCalls": 5065250,
  "nrThunks": 13233364,
  "sets": {
    "bytes": 440016672,
    "elements": 25731503,
    "number": 1769539
  },
  "sizes": {
    "Attr": 16,
    "Bindings": 16,
    "Env": 16,
    "Value": 24
  },
  "symbols": {
    "bytes": 841270,
    "number": 69995
  },
  "values": {
    "bytes": 371515296,
    "number": 15479804
  }
}
```

- Deltas (in percent)
``` json
{
  "cpuTime": -33.03893687979814,
  "envs": {
    "bytes": -38.97390934811848,
    "elements": -39.024378200211245,
    "number": -38.93639114347952
  },
  "gc": {
    "heapSize": -29.38728655474243,
    "totalBytes": -33.804112299452115
  },
  "list": {
    "bytes": -38.340161404493394,
    "concats": -41.91522340420479,
    "elements": -38.340161404493394
  },
  "nrAvoided": -40.2558006653508,
  "nrFunctionCalls": -39.09995161006413,
  "nrLookups": -34.63081331817412,
  "nrOpUpdateValuesCopied": -30.513607910009185,
  "nrOpUpdates": -40.31916714648076,
  "nrPrimOpCalls": -38.18202457924091,
  "nrThunks": -39.24369495163891,
  "sets": {
    "bytes": -31.300610355054914,
    "elements": -30.881219802823026,
    "number": -37.39911920562361
  },
  "sizes": {
    "Attr": 0.0,
    "Bindings": 0.0,
    "Env": 0.0,
    "Value": 0.0
  },
  "symbols": {
    "bytes": 0.0027339617483050915,
    "number": 0.002857346953348383
  },
  "values": {
    "bytes": -37.033485695296925,
    "number": -37.03348569529692
  }
}
```
