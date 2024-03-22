From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: catppuccin-gtk
Date: Fri, 22 Mar 2024 15:14:30 +0000
Message-ID: <298043.c2015319496@nixpkgs.nixlore.dev>
In-Reply-To: <298043@nixpkgs.nixlore.dev>
References: <298043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298043#issuecomment-2015319496
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overlay until https://github.com/NixOS/nixpkgs/pull/297683 hits nixos-unstable. 

```nix
_: final: prev: {
  pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
    (
      python-final: python-prev: {
        catppuccin = python-prev.catppuccin.overridePythonAttrs (oldAttrs: rec {
          version = "1.3.2";

          src = prev.fetchFromGitHub {
            owner = "catppuccin";
            repo = "python";
            rev = "refs/tags/v${version}";
            hash = "sha256-spPZdQ+x3isyeBXZ/J2QE6zNhyHRfyRQGiHreuXzzik=";
          };

          # can be removed next version
          disabledTestPaths = [
            "tests/test_flavour.py" # would download a json to check correctness of flavours
          ];
        });
      }
    )
  ];
}
```
