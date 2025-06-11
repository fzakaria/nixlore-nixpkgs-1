From: "KireinaHoro" <KireinaHoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.packages.*.ghcWithPackages: Fix on darwin
Date: Wed, 11 Jun 2025 14:54:37 +0000
Message-ID: <415434.c2963158692@nixpkgs.nixlore.dev>
In-Reply-To: <415434@nixpkgs.nixlore.dev>
References: <415434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415434#issuecomment-2963158692
X-GitHub-Login: KireinaHoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use ghc-binary-8.10.7 and injected packages with:

```nix
    hPkgs = pkgs.haskell.packages.ghc8107Binary;
    myGhc = hPkgs.ghcWithPackages (p: with p; [
      ghc-mtl ghc-paths
      async bytestring-trie haskell-src-exts random
    ]);
```

Looks like this works on my end.
