From: "x3lfyn" <x3lfyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bun: add baseline release
Date: Sat, 21 Sep 2024 12:00:42 +0000
Message-ID: <313760.c2365160954@nixpkgs.nixlore.dev>
In-Reply-To: <313760@nixpkgs.nixlore.dev>
References: <313760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313760#issuecomment-2365160954
X-GitHub-Login: x3lfyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Until this is merged, is there another way to install `bun` for non AVX machines?

you can override source archive
```nix
bunBaseline = pkgs.bun.overrideAttrs rec {
  passthru.sources."x86_64-linux" = pkgs.fetchurl {
    url = "https://github.com/oven-sh/bun/releases/download/bun-v1.1.27/bun-linux-x64-baseline.zip";
    hash = "sha256-FwkVP5lb2V9E8YGPkTAqVMsZmaZXMq8x5AR+99cuIX0=";
  };
  src = passthru.sources."x86_64-linux";
};
```
