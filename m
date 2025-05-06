From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Tue, 06 May 2025 04:13:16 +0000
Message-ID: <361571.r2816822477@nixpkgs.nixlore.dev>
In-Reply-To: <361571@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#pullrequestreview-2816822477
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I received this error when trying to build your feature into my configuration:
```
error:
        failed to render manual manual.md

caused by:

Identifiers present in the source must have a mapping in the redirects file.
    - module-services-networking-pihole-ftl-administration
    - module-services-networking-pihole-ftl-configuration-inherit-dnsmasq
    - module-services-networking-pihole-ftl-configuration
    - module-services-web-apps-pihole-web-configuration
    - module-services-networking-pihole-ftl-configuration-multiple-interfaces
    - module-services-networking-pihole-ftl
    - module-services-web-apps-pihole-web
```

Have I incorrectly configured my flake?
```
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs-pr.url = "github:williamvds/nixpkgs/add_pihole";
    nixos-hardware.url = "github:NixOS/nixos-hardware";

    nixos-logwatch = {
      url = "github:SFrijters/nixos-logwatch";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { nixpkgs, nixpkgs-pr, nixos-hardware, nixos-logwatch, ... }:
    {
      formatter.x86_64-linux =
        nixpkgs.legacyPackages.x86_64-linux.nixfmt-rfc-style;

      nixosConfigurations.vulcan = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          nixos-logwatch.nixosModules.logwatch
          { nixpkgs.overlays = [
              (final: prev: {
                inherit (nixpkgs-pr.legacyPackages.${prev.system})
                  pihole pihole-ftl pihole-web;
              })
            ];
          }
          "${nixpkgs-pr}/nixos/modules/services/web-apps/pihole-web.nix"
          "${nixpkgs-pr}/nixos/modules/services/networking/pihole-ftl.nix"
          ./configuration.nix
          nixos-hardware.nixosModules.apple-t2
        ];
      };
    };
}
```
