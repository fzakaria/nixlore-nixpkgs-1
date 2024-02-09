From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] nixos/lib/make-squashfs.nix: allow disabling compression
Date: Fri, 09 Feb 2024 16:37:20 +0000
Message-ID: <287514.r1872796889@nixpkgs.nixlore.dev>
In-Reply-To: <287514@nixpkgs.nixlore.dev>
References: <287514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287514#pullrequestreview-1872796889
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I was able to test out this PR by putting this into a file named `test.nix`:

```nix
let
  repo = path/to/nixpkgs;
  pkgs = import repo { };
  configuration = {
    imports = [
      "${repo}/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix"
    ];
    isoImage.squashfsCompression = null;
  };
  nixOSPackage = pkgs.nixos configuration;
in nixOSPackage.config.system.build.isoImage
```

…and then running `nix-build test.nix`.

Reviewed-by: Jayman2000 <Jayman2000@users.noreply.github.com>
