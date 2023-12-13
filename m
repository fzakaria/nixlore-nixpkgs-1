From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/modules: A round of assorted performance improvements
Date: Wed, 13 Dec 2023 04:26:57 +0000
Message-ID: <273737.c1853249704@nixpkgs.nixlore.dev>
In-Reply-To: <273737@nixpkgs.nixlore.dev>
References: <273737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273737#issuecomment-1853249704
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because ofborg is posting the evaluation performance report with `checkMeta = false`, here are the deltas using `checkMeta = true`:

``` json
{
  "cpuTime": -4.220979540693733,
  "envs": {
    "bytes": -2.5812792390687775,
    "elements": -4.030667046102138,
    "number": -1.6404360669685047
  },
  "gc": {
    "heapSize": -1.9082648688065689,
    "totalBytes": -6.231961937741872
  },
  "list": {
    "bytes": -0.41426822450232237,
    "concats": -0.005216563647053363,
    "elements": -0.41426822450232237
  },
  "nrAvoided": 8.762861000104934,
  "nrFunctionCalls": 2.099203978456984,
  "nrLookups": -8.056222273737504,
  "nrOpUpdateValuesCopied": -0.0009998505487942566,
  "nrOpUpdates": -0.003548833390354389,
  "nrPrimOpCalls": -0.3193114471500138,
  "nrThunks": -10.87584626520588,
  "sets": {
    "bytes": -7.130238304130813,
    "elements": -5.420259487165595,
    "number": -20.12622857468783
  },
  "sizes": {
    "Attr": 0.0,
    "Bindings": 0.0,
    "Env": 0.0,
    "Value": 0.0
  },
  "symbols": {
    "bytes": -0.0001363888062968499,
    "number": -0.0006235891296029195
  },
  "values": {
    "bytes": -9.684489952698812,
    "number": -9.684489952698812
  }
}
```
Values are deltas in percent.

- `before`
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

- `after`
``` json
{
  "cpuTime": 1032.0084228515625,
  "envs": {
    "bytes": 48406821680,
    "elements": 2346302492,
    "number": 1852275109
  },
  "gc": {
    "heapSize": 56056844288,
    "totalBytes": 194799245328
  },
  "list": {
    "bytes": 4840640688,
    "concats": 56451844,
    "elements": 605080086
  },
  "nrAvoided": 2175441349,
  "nrFunctionCalls": 1740047726,
  "nrLookups": 1115689840,
  "nrOpUpdateValuesCopied": 1525512739,
  "nrOpUpdates": 71034908,
  "nrPrimOpCalls": 847149651,
  "nrThunks": 1920734494,
  "sets": {
    "bytes": 41975418832,
    "elements": 2361101034,
    "number": 262362643
  },
  "sizes": {
    "Attr": 16,
    "Bindings": 16,
    "Env": 16,
    "Value": 24
  },
  "symbols": {
    "bytes": 2199591,
    "number": 160361
  },
  "values": {
    "bytes": 56729015352,
    "number": 2363708973
  }
}
```
