From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nixpkgs: Properly validate and merge nixpkgs config
Date: Thu, 07 Dec 2023 18:31:56 +0000
Message-ID: <272686.c1845898263@nixpkgs.nixlore.dev>
In-Reply-To: <272686@nixpkgs.nixlore.dev>
References: <272686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272686#issuecomment-1845898263
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`allowUnfreePredicate` should have a better type:
```nix
# configuration.nix
{ lib, ... }: {
  imports = [
    {
      nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
        "zsh-abbr"
      ];
    }
    {
      nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
        "slack"
      ];
    }
  ];
}
```
```
$ nix-instantiate --eval nixos --arg configuration ./configuration.nix -A config.nixpkgs.config.allowUnfreePredicate
<LAMBDA>

$ gh pr checkout https://github.com/NixOS/nixpkgs/pull/272686
Switched to branch 'feat/type-nixpkgs-config'

$ nix-instantiate --eval nixos --arg configuration ./configuration.nix -A config.nixpkgs.config.allowUnfreePredicate
error: The option `nixpkgs.config.allowUnfreePredicate' is defined multiple times while it's expected to be unique.

Definition values:
- In `/home/tweagysil/src/nixpkgs/main/configuration.nix': <function>
- In `/home/tweagysil/src/nixpkgs/main/configuration.nix': <function>
Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
```
