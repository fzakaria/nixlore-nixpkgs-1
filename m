From: "ovitus" <ovitus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot build cabal-install
Date: Mon, 12 Aug 2024 02:14:45 +0000
Message-ID: <333921.c2283008813@nixpkgs.nixlore.dev>
In-Reply-To: <333921@nixpkgs.nixlore.dev>
References: <333921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333921#issuecomment-2283008813
X-GitHub-Login: ovitus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know what happened recently, but if I overlay cabal-install from this commit, I'm able to build it:

https://github.com/NixOS/nixpkgs/commit/9919b666ab142a2b47ea153154f39301bd4b01d8

This is my temporary solution:
```
inputs.nixpkgs-9919b66.url = "github:NixOS/nixpkgs/9919b666ab142a2b47ea153154f39301bd4b01d8";

...

nixpkgs.overlays = 
[ ( self: super:
    { inherit
      ( import nixpkgs-9919b66
        { system = "x86_64-linux"; 
        } 
      ) cabal-install;
    }
  )
];
```
