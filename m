From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/incus: add AppArmor rules
Date: Sat, 08 Mar 2025 05:22:38 +0000
Message-ID: <386060.c2708035335@nixpkgs.nixlore.dev>
In-Reply-To: <386060@nixpkgs.nixlore.dev>
References: <386060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386060#issuecomment-2708035335
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Channel can serve a similar purpose as flake input, but it is 100% easier to use flake, and I usually mention how I dogfood my PR in my own nixos-config in the PR message (check my past PRs), but this was quite trivial so I didn't do it this time.

The easiest for you though is to just copy the extra AA rules in [`nixos/modules/virtualisation/incus.nix`](https://github.com/NixOS/nixpkgs/pull/386060/files#diff-0fdd214dae4475fe7f1e0822864e087d6ffec84c250d52d0410499c77d09c3fa) in your own config.

If you actually want to add PR as an input without flake, it should be something like this:

1. run `sudo nix-channel --add https://github.com/MakiseKurisu/nixpkgs/archive/refs/heads/incusd.tar.gz incusd && sudo nix-channel --update`
2. Add following to your nixos-config:
```nix
  disabledModules = [ "virtualisation/incus.nix" ];
  imports = [
    <incusd/nixos/modules/virtualisation/incus.nix>
   ];
```
