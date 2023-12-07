From: "accelbread" <accelbread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: File set library tracking issue and feature requests
Date: Thu, 07 Dec 2023 09:12:59 +0000
Message-ID: <266356.c1844965923@nixpkgs.nixlore.dev>
In-Reply-To: <266356@nixpkgs.nixlore.dev>
References: <266356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266356#issuecomment-1844965923
X-GitHub-Login: accelbread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the library has some issue on Nix 2.12 and earlier.

For example, take the following flake:

```nix
{
  outputs = { nixpkgs, ... }:
    let pkgs = nixpkgs.legacyPackages.x86_64-linux; in {
      packages.x86_64-linux.default = pkgs.stdenv.mkDerivation {
        name = "test";
        src = nixpkgs.lib.fileset.toSource {
          root = ./.;
          fileset = nixpkgs.lib.fileset.maybeMissing ./value;
        };
        buildPhase="touch $out";
      };
    };
}
```

Building the package on Nix 2.13 and after works with no issue.

With older Nix, I get:

```
error: access to absolute path '/nix/store' is forbidden in pure eval mode (use '--impure' to override)
```

This only occurs when root is the root dir of the flake; if it is a subdir there is no error.

I don't really need support for older Nix myself, but this did take a while to debug since it was failing with an old script that had pinned Nix.

I don't know if it is a real issue, but bringing it up in case it is or if it should be documented.
