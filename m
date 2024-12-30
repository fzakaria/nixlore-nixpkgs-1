From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qownnotes: move package to by-name directory
Date: Mon, 30 Dec 2024 19:24:49 +0000
Message-ID: <369466.c2565839795@nixpkgs.nixlore.dev>
In-Reply-To: <369466@nixpkgs.nixlore.dev>
References: <369466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369466#issuecomment-2565839795
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  pkgs/top-level/all-packages.nix is not in pkgs/by-name/

@wineee, could you help me out? Can this be mitigated? I can't remove the entry from `pkgs/top-level/all-packages.nix` because of the `stdenv` override, can't I?

```nix
  qownnotes = callPackage ../by-name/qo/qownnotes/package.nix {
    stdenv = if stdenv.hostPlatform.isDarwin then darwin.apple_sdk_11_0.stdenv else stdenv;
  };
```
