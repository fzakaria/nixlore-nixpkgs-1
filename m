From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nh: coerce flake option to string
Date: Fri, 19 Apr 2024 09:08:56 +0000
Message-ID: <305004.c2066155280@nixpkgs.nixlore.dev>
In-Reply-To: <305004@nixpkgs.nixlore.dev>
References: <305004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305004#issuecomment-2066155280
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand what are you trying to say

```
$ cat configuration.nix
{
  config,
  ...
}:
{
  boot.isContainer = true;

  programs.nh = {
    enable = true;
    flake = /etc/nixos;
  };
}
$ git add configuration.nix
$ git checkout nh-fix-flake-type
$ nix build -I nixos-config=configuration.nix -I nixpkgs=. -f ./nixos config.system.build.toplevel
$ grep FLAKE result/etc/set-environment
export FLAKE="/etc/nixos"
$ git checkout upstream/nixos-unstable
$ nix build -I nixos-config=configuration.nix -I nixpkgs=. -f ./nixos config.system.build.toplevel
$ grep FLAKE result/etc/set-environment
export FLAKE="/nix/store/92iarj2qa7kfalx247sqa333i995zycr-nixos"
```
