From: "mradalbert" <mradalbert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.11-k5test-0.10.4
Date: Wed, 05 Jun 2024 10:37:25 +0000
Message-ID: <314569.c2149465669@nixpkgs.nixlore.dev>
In-Reply-To: <314569@nixpkgs.nixlore.dev>
References: <314569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314569#issuecomment-2149465669
X-GitHub-Login: mradalbert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just built nix-darwin with home-manager on M1:
```
{
  # Packages
  inputs = {
    nixpkgs = {
      url = "github:nixos/nixpkgs/nixos-24.05";
    };

    # MacOS support
    darwin = {
      url = "github:lnl7/nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Home-Manger
    home-manager = {
      url = "github:nix-community/home-manager/release-24.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
}
```
