From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: use pandoc 3.5
Date: Wed, 20 Nov 2024 22:58:40 +0000
Message-ID: <357687.c2489703058@nixpkgs.nixlore.dev>
In-Reply-To: <357687@nixpkgs.nixlore.dev>
References: <357687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357687#issuecomment-2489703058
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@detroyejr pandoc_3_5 is already part of the Haskell package set. You can just fix the build of that via
```
  pandoc-cli_3_5 = super.pandoc-cli_3_5.overrideScope (self: super: {
    ... overrides ...
  };
```
in the `configuration-common.nix` file in the `haskell-modules` folder.
If any of the overrides you need does not exist in `hackage-packages.nix` in the right version you can generate by adding that version constraint to `extra-packages` in our `main.yaml`. Then run `maintainers/scripts/haskell/regenerate-hackage-packages.nix`.

Then you can use `haskellPackages.pandoc-cli_3_5` in quarto.
