From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libblake3: use older tbb version on macOS
Date: Tue, 25 Mar 2025 21:18:36 +0000
Message-ID: <393048.c2752571344@nixpkgs.nixlore.dev>
In-Reply-To: <393048@nixpkgs.nixlore.dev>
References: <393048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393048#issuecomment-2752571344
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I can't seem to reproduce this on my system, running on macOS `15.3.2`.

What I tried is adding `tbb_2022_0` as a new package in `packaging/dependencies.nix`:

```nix
  tbb_2022_0 = pkgs.tbb_2021_11.overrideAttrs (attrs: rec {
    version = "2022.0.0";
    src = pkgs.fetchFromGitHub {
      owner = "oneapi-src";
      repo = "oneTBB";
      tag = "v${version}";
      hash = "sha256-XOlC1+rf65oEGKDba9N561NuFo1YJhn3Q1CTGtvkn7A=";
    };
  });
```

Then compiling `nix` on the `blake3-tbb` branch as usual, and running the hash command:

```
nix --extra-experimental-features blake3-hashes hash file --type blake3 1G.bin
```

This doesn't give me any errors or crashes. So I'm not sure what is causing the problem you are seeing.
