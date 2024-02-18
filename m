From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pylibdmtx
Date: Sun, 18 Feb 2024 11:58:29 +0000
Message-ID: <289742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289742
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behaviour:
1. build `pylibdmtx`

### Build log
https://gist.github.com/leana8959/cdb7a4758823b664e1e35698cb50695a

### Additional context
I use it in a flake, here's the output attribute of it.
```nix
  outputs = {
    self,
    nixpkgs,
    flake-utils,
  }:
    flake-utils.lib.eachDefaultSystem (system: let
      pkgs = import nixpkgs {inherit system;};
      python = pkgs.python3;
      pythonPackages = ps: [
        ps.beautifulsoup4
        ps.opencv4
        pkgs.libdmtx # with out without this, it still fails
        ps.pylibdmtx
      ];
    in {
      formatter = pkgs.alejandra;
      devShell = pkgs.mkShell {
        # put your packages here !
        packages = with pkgs; [
          (python.withPackages pythonPackages)
        ];
      };
    });
```
### Notify maintainers
@grahamc

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.3.0, macOS 14.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.19.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/289742
