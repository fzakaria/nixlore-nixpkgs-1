From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/binfmt: cannot build NixOS with boot.binfmt.preferStaticEmulators on aarch64
Date: Wed, 14 May 2025 14:27:31 +0000
Message-ID: <392673.c2880459720@nixpkgs.nixlore.dev>
In-Reply-To: <392673@nixpkgs.nixlore.dev>
References: <392673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392673#issuecomment-2880459720
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meantime, this overlay seems to be working for me:

```nix
(
  _: prev:
  let
    fetchNixpkgs =
      rev:
      (import (builtins.fetchGit {
        inherit rev;
        url = "https://github.com/nixos/nixpkgs";
        ref = "master";
      }) { inherit (prev) system; });
  in
  {
    inherit ((fetchNixpkgs "a1d539f8eecffd258f3ed1ccc3a055aed56fbaa1").pkgsStatic) libselinux;
  }
)
```
