From: "nieomylnieja" <nieomylnieja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [QUESTION] Flake reference for nixpkgs is not updated
Date: Mon, 12 Feb 2024 20:24:42 +0000
Message-ID: <288379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288379
X-GitHub-Login: nieomylnieja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When running `nix flake update` on my flake which points at nixpkgs-unstable I am getting a stale, 3 days old commit instead of the latest one. I tried many things, `--refresh`, recreating the flake.lock from scratch.
What eventually worked for me was manually setting the revision with:

```sh
nix flake update --override-input nixpkgs github:NixOS/nixpkgs/2d627a2a704708673e56346fcb13d25344b8eaf3
```

Am I missing something about how `nix flake update` works?
At this time the `https://api.github.com/repos/NixOS/nixpkgs/commits/HEAD` was reporting commit sha `31a517f4d43e9d1c4df19cf2f1e0db83e7afa432` while my flake was hell bent on keeping `d934204a0f8d9198e1e4515dd6fec76a139c87f0` sha.

I'm also surprised that `https://search.nixos.org/packages` seems to be quiet behind on unstable channel, I noticed that for `go` which was available for almost a week now in version 1.22. Could that be related? Even though I updated the rev for nixpkgs unstable, I'm still not getting go 1.22 installed.

Before update:

```nix
    "nixpkgs": {
      "locked": {
        "lastModified": 1707546158,
        "narHash": "sha256-nYYJTpzfPMDxI8mzhQsYjIUX+grorqjKEU9Np6Xwy/0=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "d934204a0f8d9198e1e4515dd6fec76a139c87f0",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
```

### Steps to reproduce

I'm not sure If this is reproducible on other setups.

My nix flake:

```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nur.url = "github:nix-community/NUR";
  };

  outputs = {
    nixpkgs,
    home-manager,
    nur,
    ...
  }: let
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
  in {
    formatter.${system} = pkgs.alejandra;

    homeConfigurations.mh = home-manager.lib.homeManagerConfiguration {
      inherit pkgs;
      modules = [
        ./home.nix
        {
          nixpkgs.overlays = [nur.overlay];
        }
      ];
    };
  };
}
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.12-100.fc37.x86_64, Fedora Linux, 37 (Workstation Edition), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.16.1`
 - nixpkgs: `/home/mh/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/288379
