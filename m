From: "Dreaming-Codes" <Dreaming-Codes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] btcpayserver: 1.13.7 -> 2.0.5
Date: Thu, 16 Jan 2025 17:21:54 +0000
Message-ID: <372775.c2596295325@nixpkgs.nixlore.dev>
In-Reply-To: <372775@nixpkgs.nixlore.dev>
References: <372775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372775#issuecomment-2596295325
X-GitHub-Login: Dreaming-Codes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any news and this release, as the BTCPayplugins are now not working for security reasons when running the old BTCpayserver? Thank you all!

If you're using flakes you can just add my repo in your flake inputs while waiting for this to be merged.
Example:
flake.nix
```nix
{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-24.11";
    nix-bitcoin.url = "github:fort-nix/nix-bitcoin/release";
    nixpkgs-btcpayserverpatch.url =
      "github:Dreaming-Codes/nixpkgs/update-btcpayserver";
  };

  outputs = inputs@{ self, nixpkgs, nix-bitcoin, ... }:
    let system = "x86_64-linux";
    in {
      nixosConfigurations.test = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = { inherit inputs; };
        modules =
          [ nix-bitcoin.nixosModules.default ./btcpay.nix ./configuration.nix ];
      };
    };
}
```
btcpay.nix
```nix
{ config, lib, pkgs, inputs, ... }: {
  services.btcpayserver = {
    enable = true;
    package =
        inputs.nixpkgs-btcpayserverpatch.legacyPackages."${pkgs.system}".btcpayserver;
  };
}

```
