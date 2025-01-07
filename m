From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hatch
Date: Tue, 07 Jan 2025 04:31:05 +0000
Message-ID: <366359.c2574371968@nixpkgs.nixlore.dev>
In-Reply-To: <366359@nixpkgs.nixlore.dev>
References: <366359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366359#issuecomment-2574371968
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on NixOS(-unstable) and hatch has been failing to build for me after I updated past the `d70bd19e0a38ad4790d3913bf08fcbfc9eeca507` commit in nixos-unstable. Unfortunately I'm not exactly sure in *which* commit, and I hesitate to bisect nixpkgs but I might try and work that out here soon.

I checked out the latest staging (`4113df818076e310a0bd6d8190a12c5a3a78b27c`) to double check and hatch technically builds fine but is failing in the pytestCheckPhase, which is exactly the same as what happens on nixos-unstable.

Build log: https://gist.github.com/NullCub3/4048e36a75f3b2c836cb1e86971723bc

I've so far worked around this in my NixOS config by setting doCheck to false, but this is obviously not ideal:
```nix
nixpkgs.overlays = [
  (final: prev: {
    hatch = prev.hatch.overridePythonAttrs { doCheck = false; };
  })
];
```
