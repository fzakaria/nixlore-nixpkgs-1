From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pkgs/top-level/stage.nix: add crossStdenv
Date: Sun, 25 May 2025 01:57:33 +0000
Message-ID: <410056.c2907552531@nixpkgs.nixlore.dev>
In-Reply-To: <410056@nixpkgs.nixlore.dev>
References: <410056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410056#issuecomment-2907552531
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did a little benchmarking for musl on aarch64-linux.

## `crossStdenv.configs.aarch64-unknown-linux-musl`
```json
{
  "cpuTime": 0.43762001395225525,
  "envs": {
    "bytes": 5428488,
    "elements": 369695,
    "number": 308866
  },
  "gc": {
    "cycles": 1,
    "heapSize": 402915328,
    "totalBytes": 79396896
  },
  "list": {
    "bytes": 717400,
    "concats": 4609,
    "elements": 89675
  },
  "nrAvoided": 294217,
  "nrExprs": 135112,
  "nrFunctionCalls": 295668,
  "nrLookups": 152167,
  "nrOpUpdateValuesCopied": 2227726,
  "nrOpUpdates": 12343,
  "nrPrimOpCalls": 114176,
  "nrThunks": 263414,
  "sets": {
    "bytes": 42449136,
    "elements": 2626304,
    "number": 26767
  },
  "sizes": {
    "Attr": 16,
    "Bindings": 16,
    "Env": 8,
    "Value": 24
  },
  "symbols": {
    "bytes": 321885,
    "number": 32150
  },
  "time": {
    "cpu": 0.43762001395225525,
    "gc": 0.043000000000000003,
    "gcFraction": 0.09825876017793679
  },
  "values": {
    "bytes": 20363664,
    "number": 848486
  }
}
```

## `pkgsMusl.stdenv`
```json
{
  "cpuTime": 0.5026220083236694,
  "envs": {
    "bytes": 4656672,
    "elements": 324861,
    "number": 257223
  },
  "gc": {
    "cycles": 1,
    "heapSize": 402915328,
    "totalBytes": 125050816
  },
  "list": {
    "bytes": 601264,
    "concats": 4389,
    "elements": 75158
  },
  "nrAvoided": 262676,
  "nrExprs": 131023,
  "nrFunctionCalls": 242926,
  "nrLookups": 125858,
  "nrOpUpdateValuesCopied": 3930750,
  "nrOpUpdates": 13551,
  "nrPrimOpCalls": 104327,
  "nrThunks": 322854,
  "sets": {
    "bytes": 73163712,
    "elements": 4542912,
    "number": 29820
  },
  "sizes": {
    "Attr": 16,
    "Bindings": 16,
    "Env": 8,
    "Value": 24
  },
  "symbols": {
    "bytes": 320546,
    "number": 32025
  },
  "time": {
    "cpu": 0.5026220083236694,
    "gc": 0.07200000000000001,
    "gcFraction": 0.14324880090335151
  },
  "values": {
    "bytes": 32448624,
    "number": 1352026
  }
}
```
