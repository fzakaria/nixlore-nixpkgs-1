From: "sellout" <sellout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Expose some additional nixosModules
Date: Tue, 17 Oct 2023 15:13:26 +0000
Message-ID: <261660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261660
X-GitHub-Login: sellout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are “general” modules that provide options without config and are already relied on by other projects (such as home-manager). Exposing them this way makes them an explicit part of the nixpkgs flake interface and can allow other projects to use, e.g.,

    nixpkgs.nixosModules.assertions

rather than something like

    (pkgs.path + "/nixos/modules/misc/assertions.nix")

which is bad not only because it treats the directory structure of nixpkgs as an interface, but also because it shouldn’t be necessary to have `pkgs` at the point modules are loaded (as opposed to when they are applied).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/261660
base-commit: 9183ed1b95df5103af274445b5f75c73ed398a1c
