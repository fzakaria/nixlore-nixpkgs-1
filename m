From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: Add arm-embedded-nano
Date: Wed, 26 Mar 2025 18:25:16 +0000
Message-ID: <392204.c2755394573@nixpkgs.nixlore.dev>
In-Reply-To: <392204@nixpkgs.nixlore.dev>
References: <392204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392204#issuecomment-2755394573
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I double checked just to make sure, I tested it before with 
```nix
crossPkgs = import nixpkgs {
    localSystem = pkgs.stdenv.buildPlatform;
    crossSystem = {
        config = "arm-none-eabi";
        libc = "newlib-nano";
    };
};
```
and `pkgsCross.arm-embedded-nano` from this PR is able to build the firmware I work on that uses newlib-nano.
