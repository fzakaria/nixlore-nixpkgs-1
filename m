From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: disallow setting config, options in specialArgs of evalModules
Date: Sun, 16 Mar 2025 12:40:34 +0000
Message-ID: <388834.c2727374622@nixpkgs.nixlore.dev>
In-Reply-To: <388834@nixpkgs.nixlore.dev>
References: <388834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388834#issuecomment-2727374622
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay since we dont have a performance report in ci for now. I did a comparison of two nixos system evaluations without any modules:

  Master
```json
{
  "cpuTime": 3.697922945022583,
  "envs": {
    "bytes": 116693440,
    "elements": 8386940,
    "number": 6199740
  },
  "gc": {
    "cycles": 4,
    "heapSize": 655024128,
    "totalBytes": 987361840
  },
  "list": {
    "bytes": 17014552,
    "concats": 262373,
    "elements": 2126819
  },
  "nrAvoided": 6220321,
  "nrExprs": 1405485,
  "nrFunctionCalls": 5431674,
  "nrLookups": 3366481,
  "nrOpUpdateValuesCopied": 15756596,
  "nrOpUpdates": 396272,
  "nrPrimOpCalls": 2480453,
  "nrThunks": 7638911,
  "sets": {
    "bytes": 381391424,
    "elements": 22265372,
    "number": 1571592
  },
  "sizes": {
    "Attr": 16,
    "Bindings": 16,
    "Env": 8,
    "Value": 24
  },
  "symbols": {
    "bytes": 1041105,
    "number": 87181
  },
  "time": {
    "cpu": 3.697922945022583,
    "gc": 1.228,
    "gcFraction": 0.3320783094339194
  },
  "values": {
    "bytes": 318556104,
    "number": 13273171
  }
}
```
  Branch
```json
{
  "cpuTime": 2.979763984680176,
  "envs": {
    "bytes": 108966392,
    "elements": 7910867,
    "number": 5709932
  },
  "gc": {
    "cycles": 4,
    "heapSize": 671805440,
    "totalBytes": 975337952
  },
  "list": {
    "bytes": 15991096,
    "concats": 262476,
    "elements": 1998887
  },
  "nrAvoided": 5854512,
  "nrExprs": 1403768,
  "nrFunctionCalls": 4939656,
  "nrLookups": 3120541,
  "nrOpUpdateValuesCopied": 16194862,
  "nrOpUpdates": 399227,
  "nrPrimOpCalls": 2353469,
  "nrThunks": 7527100,
  "sets": {
    "bytes": 386707904,
    "elements": 22593540,
    "number": 1575704
  },
  "sizes": {
    "Attr": 16,
    "Bindings": 16,
    "Env": 8,
    "Value": 24
  },
  "symbols": {
    "bytes": 1037900,
    "number": 86950
  },
  "time": {
    "cpu": 2.979763984680176,
    "gc": 0.986,
    "gcFraction": 0.3308986903222234
  },
  "values": {
    "bytes": 312670920,
    "number": 13027955
  }
}
```
I hope i didn't make any mistakes. But it seems number of thunks going down.

7638911 -> 7527100  => Delta -1.4%
