From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaylock-plugin: init at unstable-2025-01-28
Date: Wed, 30 Oct 2024 17:24:00 +0000
Message-ID: <352330.rc1823089116@nixpkgs.nixlore.dev>
In-Reply-To: <352330.rc1822559330@nixpkgs.nixlore.dev>
References: <352330@nixpkgs.nixlore.dev> <352330.rc1822559330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352330#discussion_r1823089116
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swaylock-plugin/package.nix b/pkgs/by-name/sw/swaylock-plugin/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mstoeckl";
> +    repo = "swaylock-plugin";
> +    rev = "v${version}";
> +    hash = "sha256-Kd6Gqs+YnQu3qKfEeqW5CG38bU2gH2hqjoFEojWa8a4=";
> +  };
> +in
> +stdenv.mkDerivation {

Thanks for the links.

This let binding shouldn't break overrideAttrs. I just double checked that with:

```
$ cat test.nix         
let
  pkgs = import ./. {};
in
  pkgs.swaylock-plugin.overrideAttrs(final: previous:{
    version = previous.version + "-hello";
  })
  
  (...)
  
$ nix-build test.nix            
this derivation will be built:
  /nix/store/by8mn2c6b9x26p1sm79q6aa8n1kn1gns-swaylock-plugin-1.8.0-hello.drv
building '/nix/store/by8mn2c6b9x26p1sm79q6aa8n1kn1gns-swaylock-plugin-1.8.0-hello.drv'...
Running phase: unpackPhase
```

(you can see the version number getting appended "hello" in the derivation name)

But maybe I'm missing your point here and do not see the issue you wanted to point out?

I was wondering what's the runtime cost of this let/in vs finalAttrs style:

For the let binding:
```json
{
  "cpuTime": 0.280131995677948,
  "envs": {
    "bytes": 1157624,
    "elements": 88356,
    "number": 56347
  },
  "gc": {
    "heapSize": 402915328,
    "totalBytes": 47709456
  },
  "list": {
    "bytes": 150776,
    "concats": 1604,
    "elements": 18847
  },
  "nrAvoided": 77783,
  "nrFunctionCalls": 47534,
  "nrLookups": 27758,
  "nrOpUpdateValuesCopied": 1675813,
  "nrOpUpdates": 5944,
  "nrPrimOpCalls": 39094,
  "nrThunks": 220785,
  "sets": {
    "bytes": 31040960,
    "elements": 1926584,
    "number": 13476
  },
  "sizes": {
    "Attr": 16,
    "Bindings": 16,
    "Env": 8,
    "Value": 24
  },
  "symbols": {
    "bytes": 267700,
    "number": 27576
  },
  "values": {
    "bytes": 9691704,
    "number": 403821
  }
}
```

For the finalAttrs fixed point:

```json
{
  "cpuTime": 0.23077300190925598,
  "envs": {
    "bytes": 1157648,
    "elements": 88358,
    "number": 56348
  },
  "gc": {
    "heapSize": 402915328,
    "totalBytes": 47709456
  },
  "list": {
    "bytes": 150776,
    "concats": 1604,
    "elements": 18847
  },
  "nrAvoided": 77782,
  "nrFunctionCalls": 47535,
  "nrLookups": 27758,
  "nrOpUpdateValuesCopied": 1675813,
  "nrOpUpdates": 5944,
  "nrPrimOpCalls": 39094,
  "nrThunks": 220788,
  "sets": {
    "bytes": 31040960,
    "elements": 1926584,
    "number": 13476
  },
  "sizes": {
    "Attr": 16,
    "Bindings": 16,
    "Env": 8,
    "Value": 24
  },
  "symbols": {
    "bytes": 267700,
    "number": 27576
  },
  "values": {
    "bytes": 9691776,
    "number": 403824
  }
}
```

The perf is overall pretty similar. The let/in version allocates two envs less, resulting in saving (1157624 bytes vs 1157648 bytes) 24 bytes.

Provided this small difference, I'd be up to keep the let/in style. However, if you prefer the fixed point style, I won't die on this hill, the perf difference is not big.
