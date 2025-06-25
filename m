From: "PigeonF" <PigeonF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/binfmt: cannot build NixOS with boot.binfmt.preferStaticEmulators on aarch64
Date: Wed, 25 Jun 2025 11:55:46 +0000
Message-ID: <392673.c3004501346@nixpkgs.nixlore.dev>
In-Reply-To: <392673@nixpkgs.nixlore.dev>
References: <392673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392673#issuecomment-3004501346
X-GitHub-Login: PigeonF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to fix the build on `release-25.05` with the following overlay

```nix
final: previous: {
  nettle = previous.nettle.overrideAttrs (
    lib.optionalAttrs final.stdenv.hostPlatform.isStatic {
      CCPIC = "-fPIC";
    }
  );
};
```

This builds the nettle library [with `-fPIC` instead of `-fpic`](https://git.lysator.liu.se/nettle/nettle/-/blob/nettle_3.10.1_release_20241230/aclocal.m4?ref_type=tags#L2-37), which fixes the linking error in OP's post.

Note that I am unable to confirm that the actual emulation part works, since I get a segfault when trying this in a VM on a macOS host.
