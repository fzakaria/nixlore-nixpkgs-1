From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs eval time is increasing too fast
Date: Sun, 14 Jul 2024 03:49:26 +0000
Message-ID: <320528.c2227185095@nixpkgs.nixlore.dev>
In-Reply-To: <320528@nixpkgs.nixlore.dev>
References: <320528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320528#issuecomment-2227185095
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a hunch `Cargo.lock` files might be causing problems. To test this theory, I stubbed their parsing by replacing https://github.com/NixOS/nixpkgs/blob/a62a01180606bf2f3807aed22ca4098a41c6f561/pkgs/build-support/rust/import-cargo-lock.nix#L262 with `""` and making all `Cargo.lock` files empty (`fd Cargo.lock -X sh -c 'echo | tee {}'`). I then tested before and after.

We spend about 30% of our eval time and 15% of our heap size on parsing/handling `Cargo.lock` files:
```
$ nix --version
nix (Lix, like Nix) 2.90.0-rc1
```
a62a01180606bf2f3807aed22ca4098a41c6f561:
```
{
  "cpuTime": 76.9637680053711,
  "envs": {
    "bytes": 3409693504,
    "elements": 253308386,
    "number": 172903302
  },
  "gc": {
    "heapSize": 13862367232,
    "totalBytes": 26579119472
  },
  "list": {
    "bytes": 710862960,
    "concats": 16410139,
    "elements": 88857870
  },
  "nrAvoided": 204104994,
  "nrFunctionCalls": 156648818,
  "nrLookups": 79297894,
  "nrOpUpdateValuesCopied": 442157128,
  "nrOpUpdates": 21092997,
  "nrPrimOpCalls": 83293818,
  "nrThunks": 237313579,
  "sets": {
    "bytes": 9959639024,
    "elements": 586641136,
    "number": 35836303
  },
  "sizes": {
    "Attr": 16,
    "Bindings": 16,
    "Env": 8,
    "Value": 24
  },
  "symbols": {
    "bytes": 2368176,
    "number": 171078
  },
  "values": {
    "bytes": 7275923184,
    "number": 303163466
  }
}

real	1m22.266s
user	1m17.120s
sys	0m4.726s
```
a62a01180606bf2f3807aed22ca4098a41c6f561 (stubbed):
```
{
  "cpuTime": 59.946327209472656,
  "envs": {
    "bytes": 2568382656,
    "elements": 190128834,
    "number": 130918998
  },
  "gc": {
    "heapSize": 12067205120,
    "totalBytes": 21380865600
  },
  "list": {
    "bytes": 635086560,
    "concats": 12757511,
    "elements": 79385820
  },
  "nrAvoided": 149374377,
  "nrFunctionCalls": 118551974,
  "nrLookups": 62084350,
  "nrOpUpdateValuesCopied": 367865584,
  "nrOpUpdates": 15322106,
  "nrPrimOpCalls": 60336171,
  "nrThunks": 176102963,
  "sets": {
    "bytes": 8241294736,
    "elements": 487038438,
    "number": 28042483
  },
  "sizes": {
    "Attr": 16,
    "Bindings": 16,
    "Env": 8,
    "Value": 24
  },
  "symbols": {
    "bytes": 2313257,
    "number": 169549
  },
  "values": {
    "bytes": 5733585480,
    "number": 238899395
  }
}


real	0m59.247s
user	0m55.028s
sys	0m3.957s
```
Delta side-by-side
```
Δ tmp/normal.json ⟶   tmp/stubbed.json
──────────────────────────────────────────────────────────────────────────────────────────────────

─────┐
• 1: │
─────┘
│  1 │{                                          │  1 │{
│  2 │    "cpuTime": 76.9637680053711,           │  2 │    "cpuTime": 59.946327209472656,
│  3 │    "envs": {                              │  3 │    "envs": {
│  4 │        "bytes": 3409693504,               │  4 │        "bytes": 2568382656,
│  5 │        "elements": 253308386,             │  5 │        "elements": 190128834,
│  6 │        "number": 172903302                │  6 │        "number": 130918998
│  7 │    },                                     │  7 │    },
│  8 │    "gc": {                                │  8 │    "gc": {
│  9 │        "heapSize": 13862367232,           │  9 │        "heapSize": 12067205120,
│ 10 │        "totalBytes": 26579119472          │ 10 │        "totalBytes": 21380865600
│ 11 │    },                                     │ 11 │    },
│ 12 │    "list": {                              │ 12 │    "list": {
│ 13 │        "bytes": 710862960,                │ 13 │        "bytes": 635086560,
│ 14 │        "concats": 16410139,               │ 14 │        "concats": 12757511,
│ 15 │        "elements": 88857870               │ 15 │        "elements": 79385820
│ 16 │    },                                     │ 16 │    },
│ 17 │    "nrAvoided": 204104994,                │ 17 │    "nrAvoided": 149374377,
│ 18 │    "nrFunctionCalls": 156648818,          │ 18 │    "nrFunctionCalls": 118551974,
│ 19 │    "nrLookups": 79297894,                 │ 19 │    "nrLookups": 62084350,
│ 20 │    "nrOpUpdateValuesCopied": 442157128,   │ 20 │    "nrOpUpdateValuesCopied": 367865584,
│ 21 │    "nrOpUpdates": 21092997,               │ 21 │    "nrOpUpdates": 15322106,
│ 22 │    "nrPrimOpCalls": 83293818,             │ 22 │    "nrPrimOpCalls": 60336171,
│ 23 │    "nrThunks": 237313579,                 │ 23 │    "nrThunks": 176102963,
│ 24 │    "sets": {                              │ 24 │    "sets": {
│ 25 │        "bytes": 9959639024,               │ 25 │        "bytes": 8241294736,
│ 26 │        "elements": 586641136,             │ 26 │        "elements": 487038438,
│ 27 │        "number": 35836303                 │ 27 │        "number": 28042483
│ 28 │    },                                     │ 28 │    },
│ 29 │    "sizes": {                             │ 29 │    "sizes": {
│ 30 │        "Attr": 16,                        │ 30 │        "Attr": 16,

──────┐
• 33: │
──────┘
│ 33 │        "Value": 24                        │ 33 │        "Value": 24
│ 34 │    },                                     │ 34 │    },
│ 35 │    "symbols": {                           │ 35 │    "symbols": {
│ 36 │        "bytes": 2368176,                  │ 36 │        "bytes": 2313257,
│ 37 │        "number": 171078                   │ 37 │        "number": 169549
│ 38 │    },                                     │ 38 │    },
│ 39 │    "values": {                            │ 39 │    "values": {
│ 40 │        "bytes": 7275923184,               │ 40 │        "bytes": 5733585480,
│ 41 │        "number": 303163466                │ 41 │        "number": 238899395
│ 42 │    }                                      │ 42 │    }
│ 43 │}                                          │ 43 │}
```
