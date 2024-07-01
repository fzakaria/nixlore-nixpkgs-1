From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.lib.compose: don't disable library profiling in justStaticExecutables
Date: Mon, 01 Jul 2024 16:15:00 +0000
Message-ID: <323823.c2200560161@nixpkgs.nixlore.dev>
In-Reply-To: <323823@nixpkgs.nixlore.dev>
References: <323823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323823#issuecomment-2200560161
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0 rebuilds so I guess everything went well. This now works: 
```nix 
let pkgs = legacyPackages.x86_64-linux;
    hlib = pkgs.haskell.lib.compose; 
in  hlib.justStaticExecutables (hlib.enableExecutableProfiling pkgs.haskellPackages.ormolu)
```
