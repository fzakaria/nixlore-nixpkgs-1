From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleport_15: init at 15.2.2, teleport_12: remove
Date: Sun, 04 Feb 2024 22:03:48 +0000
Message-ID: <285922.c1925940231@nixpkgs.nixlore.dev>
In-Reply-To: <285922@nixpkgs.nixlore.dev>
References: <285922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285922#issuecomment-1925940231
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `pkgs/by-name` only requires _new_ packages to use it, and that is based on whether the new definition looks like `<attr> = callPackage ...`, which is the case here.

Since there's a `generic.nix` file used by all the versions, you're a bit [more restricted](https://github.com/NixOS/nixpkgs/tree/master/pkgs/test/nixpkgs-check-by-name#nix-parser-checks) in what you can do, but there's some options:
- My recommendation: Avoid `pkgs/by-name` for now by creating a package set for all versions, either like this:
  ```nix
    teleportVersions = callPackages ../servers/teleport { };
    inherit (teleportVersions) teleport_14 teleport_15 teleport;
  ```
  Or if you don't want to expose `teleportVersions` to users:
  ```nix
    inherit (callPackages ../servers/teleport { })
      teleport_14 teleport_15 teleport;
  ```
  - <s>There's a bug in the `pkgs/by-name` check that would still complain about this, see https://github.com/NixOS/nixpkgs/pull/285089, but this would be allowed</s>

    Now fixed!
- Alternatively, expose `generic.nix` as `pkgs.teleportGeneric`, such that you can refactor the individual versions to use `pkgs/by-name`, each of which taking `teleportGeneric` as an argument:
  ```nix
  { teleportGeneric }:
  teleportGeneric { ... }
  ```
