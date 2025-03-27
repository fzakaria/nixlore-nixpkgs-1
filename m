From: "eripa" <eripa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: az-pim-cli
Date: Thu, 27 Mar 2025 20:57:10 +0000
Message-ID: <393823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393823
X-GitHub-Login: eripa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the package

[az-pim-cli](https://github.com/netr0m/az-pim-cli) is a utility to list and activate Azure Entra ID Privileged Identity Management roles from the CLI.

It is Go based so should be buildable in similar ways as other Go based tools.


### Upstream homepage

https://github.com/netr0m/az-pim-cli

### Source URL

https://github.com/netr0m/az-pim-cli

### License

MIT license

### Platforms

x86_64-linux, aarch64-linux, x86_64-darwin, aarch64-darwin

### Additional context

For reference I have been using this flake on my own to install it:


```nix
{
  description = "Flake to install az-pim-cli Go CLI tool (v1.6.0)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs";
  };

  outputs =
    { self, nixpkgs }:
    let
      supportedSystems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];
      forAllSystems =
        f:
        builtins.listToAttrs (
          map (system: {
            name = system;
            value = f system;
          }) supportedSystems
        );
    in
    {
      packages = forAllSystems (
        system:
        let
          pkgs = import nixpkgs { inherit system; };
        in
        {
          az-pim-cli = pkgs.buildGoModule {
            pname = "az-pim-cli";
            version = "1.6.0";

            src = pkgs.fetchFromGitHub {
              owner = "netr0m";
              repo = "az-pim-cli";
              rev = "v1.6.0";
              sha256 = "sha256-Zi/DNTroMews4PvPCeLWSq74xWdZ22NO2VtmW91zcfs="; # Run `nix build` to get the correct hash
            };

            vendorHash = "sha256-g4NcRNmHXS3mOtE0nbV96vFFoVzGFbAvcj/vkdXshoU=";
          };
        }
      );

      defaultPackage = forAllSystems (system: self.packages.${system}.az-pim-cli);
    };
}
```

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28new%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%220.kind%3A+packaging+request%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### For this package's maintainers:


Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/393823
