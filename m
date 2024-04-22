From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pylibdmtx
Date: Mon, 22 Apr 2024 21:45:22 +0000
Message-ID: <289742.c2071005549@nixpkgs.nixlore.dev>
In-Reply-To: <289742@nixpkgs.nixlore.dev>
References: <289742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289742#issuecomment-2071005549
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to their [page](https://pypi.org/project/pylibdmtx/), 3.11 is not on the list of supported python version. Since python3 is an alias for python311 on channel 23.11 at the moment, this might be an issue?

Furthermore, I have tested to build the package with different versions of `pythonPackages`.

```nix
{
  inputs = {
    nixpkgs.url = "https://flakehub.com/f/NixOS/nixpkgs/0.1.614481.tar.gz";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    inputs:
    inputs.flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import inputs.nixpkgs { inherit system; };
      in
      {
        formatter = pkgs.nixfmt;
        packages = {
          pylibdmtx39 = pkgs.lib.callPackageWith (pkgs // pkgs.python39Packages) ./pylibdmtx.nix { };
          pylibdmtx310 = pkgs.lib.callPackageWith (pkgs // pkgs.python310Packages) ./pylibdmtx.nix { };
          pylibdmtx311 = pkgs.lib.callPackageWith (pkgs // pkgs.python311Packages) ./pylibdmtx.nix { };
        };
      }
    );
}
```

where `pylidmtx.nix` is the nix expression currently available on nixpkgs.

These three all failed with the same error in the gist in the first post.

I don't have much idea why it's not building, I hope these information help :)
