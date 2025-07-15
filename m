From: "gfyrag" <gfyrag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: renovate: cannot install using "nix profile install"
Date: Tue, 15 Jul 2025 15:35:37 +0000
Message-ID: <425474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425474
X-GitHub-Login: gfyrag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I have a simple flake : 
```
{
  description = "A Nix-flake-based Go 1.24 development environment";

  inputs = {
    nixpkgs.url = "https://flakehub.com/f/NixOS/nixpkgs/0.1.*.tar.gz";

    nur = {
      url = "github:nix-community/NUR";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, nur }:
    let
      goVersion = 24;

      supportedSystems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];

      forEachSupportedSystem = f:
        nixpkgs.lib.genAttrs supportedSystems (system:
          let
            pkgs = import nixpkgs {
              inherit system;
              overlays = [ self.overlays.default nur.overlays.default ];
              config.allowUnfree = true;
            };
          in
          f { pkgs = pkgs; system = system; }
        );

    in
    {
      overlays.default = final: prev: {
        go = final."go_1_${toString goVersion}";
      };

      devShells = forEachSupportedSystem ({ pkgs, system }:
        {
          default = pkgs.mkShell {
            packages = with pkgs; [
              go
            ];
          };
        }
      );
    };
}
```

All is ok when running a `nix develop --install`.

But when I try to add a package using the command : `nix profile install nixpkgs#renovate`, it fails with the following error : 
```
       >  ERR_PNPM_NO_OFFLINE_TARBALL  A package is missing from the store but cannot download it in offline mode. The missing package may be downloaded from https://registry.npmjs.org/fast-xml-parser/-/fast-xml-parser-4.4.1.tgz.
```



### Steps to reproduce

Create a file `flake.nix` with the following content : 
```
{
  description = "A Nix-flake-based Go 1.24 development environment";

  inputs = {
    nixpkgs.url = "https://flakehub.com/f/NixOS/nixpkgs/0.1.*.tar.gz";

    nur = {
      url = "github:nix-community/NUR";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, nur }:
    let
      goVersion = 24;

      supportedSystems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];

      forEachSupportedSystem = f:
        nixpkgs.lib.genAttrs supportedSystems (system:
          let
            pkgs = import nixpkgs {
              inherit system;
              overlays = [ self.overlays.default nur.overlays.default ];
              config.allowUnfree = true;
            };
          in
          f { pkgs = pkgs; system = system; }
        );

    in
    {
      overlays.default = final: prev: {
        go = final."go_1_${toString goVersion}";
      };

      devShells = forEachSupportedSystem ({ pkgs, system }:
        {
          default = pkgs.mkShell {
            packages = with pkgs; [
              go
            ];
          };
        }
      );
    };
}
```

Then issue commands : 
```
$ nix develop --install
$ nix profile install nixpkgs#renovate
```

### Expected behaviour

The package should be installed.

### Screenshots

_No response_

### Relevant log output

```console
 >  ERR_PNPM_NO_OFFLINE_TARBALL  A package is missing from the store but cannot download it in offline mode. The missing package may be downloaded from https://registry.npmjs.org/fast-xml-parser/-/fast-xml-parser-4.4.1.tgz.
```

### Additional context

_No response_

### System metadata

these 8 paths will be fetched (21.97 MiB download, 255.57 MiB unpacked):
  /nix/store/6474hmngypzgdkljsp60iwnr8ir4ix9g-DarwinTools-1
  /nix/store/bbq3psy4xax2xyw39fmlihql4czpca7k-apple-sdk-11.3
  /nix/store/y027c8mz3c24xgm3p7q3y6mxc3bdw5n8-cctools-binutils-darwin-1010.6
  /nix/store/i11z47x31pkhxbz54fq8jxhmz2psh1nb-cctools-binutils-darwin-wrapper-1010.6
  /nix/store/702wr5c2h7z8r6nhl7sjrw5d0af9xbdv-clang-19.1.7
  /nix/store/1g645wydyvns7dy8gy27dq0n3rbkd712-clang-wrapper-19.1.7
  /nix/store/c7k38hibar1qwcapwhl3fmslinmqzafs-nix-info
  /nix/store/rc2ghg881pd2j4np3jq8plk7vdavx1xh-stdenv-darwin
copying path '/nix/store/6474hmngypzgdkljsp60iwnr8ir4ix9g-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/702wr5c2h7z8r6nhl7sjrw5d0af9xbdv-clang-19.1.7' from 'https://cache.nixos.org'...
copying path '/nix/store/c7k38hibar1qwcapwhl3fmslinmqzafs-nix-info' from 'https://cache.nixos.org'...
copying path '/nix/store/y027c8mz3c24xgm3p7q3y6mxc3bdw5n8-cctools-binutils-darwin-1010.6' from 'https://cache.nixos.org'...
copying path '/nix/store/bbq3psy4xax2xyw39fmlihql4czpca7k-apple-sdk-11.3' from 'https://cache.nixos.org'...
copying path '/nix/store/i11z47x31pkhxbz54fq8jxhmz2psh1nb-cctools-binutils-darwin-wrapper-1010.6' from 'https://cache.nixos.org'...
copying path '/nix/store/1g645wydyvns7dy8gy27dq0n3rbkd712-clang-wrapper-19.1.7' from 'https://cache.nixos.org'...
copying path '/nix/store/rc2ghg881pd2j4np3jq8plk7vdavx1xh-stdenv-darwin' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.29.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/af3klscgd52myfzfjgmipcki5briz0cj-nixpkgs/nixpkgs`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/425474
