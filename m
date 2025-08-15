From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitfocus-companion: init at 4.3.4
Date: Fri, 15 Aug 2025 12:05:45 +0000
Message-ID: <418848.c3191357666@nixpkgs.nixlore.dev>
In-Reply-To: <418848@nixpkgs.nixlore.dev>
References: <418848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418848#issuecomment-3191357666
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using this janky Nix script worked for aarch64-linux cross compile from x86_64-linux. It might have some aarch64-linux dependencies not in the binary cache and I now realize that building it natively would have worked because I have binfmt emulation.
```nix
let
  # take the majority of packages from the binary cache
  aarch64 = import ./. {
    system = "aarch64-linux";
  };
  # cross-compile only bitfocus-companion
  crossA64 = import ./. {
    system = "x86_64-linux";
    crossSystem = "aarch64-linux";
  };
in
aarch64.bitfocus-companion.override (old: {
  stdenv = crossA64.stdenv;
})
```
