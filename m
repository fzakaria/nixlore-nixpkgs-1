From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rpy2: add zstd
Date: Tue, 06 May 2025 02:13:28 +0000
Message-ID: <403646.c2853075141@nixpkgs.nixlore.dev>
In-Reply-To: <403646@nixpkgs.nixlore.dev>
References: <403646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403646#issuecomment-2853075141
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should be the correct way to do it:

```nix
rpy2 = callPackage ../development/python-modules/rpy2 { inherit (pkgs) zstd; };
```

`zstd` by itself links to the `python3Packages.zstd` which is not what we want. I guess this is just a side effect of this being in `python-packages.nix`?
