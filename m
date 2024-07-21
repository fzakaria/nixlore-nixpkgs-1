From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Second monitor stops working after nvidia update
Date: Sun, 21 Jul 2024 08:43:24 +0000
Message-ID: <324252.c2241530334@nixpkgs.nixlore.dev>
In-Reply-To: <324252@nixpkgs.nixlore.dev>
References: <324252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324252#issuecomment-2241530334
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If there is a fix I'd love to hear it.

@SpiderUnderUrBed

As a workaround if you don't want to switch to a different nvidia channel, I recommend pinning your nvidia and kernel version before the problematic nvidia update got into nixpkgs.

Without flakes
```
{ lib, ... }:

let
  pkgs-nvidia = import
    (
      builtins.fetchTarball "https://github.com/nixos/nixpkgs/tarball/b2852eb9365c6de48ffb0dc2c9562591f652242a"
    )
    { };
in
{
  hardware.nvidia.package = pkgs-nvidia.linuxPackages.nvidiaPackages.latest;

  boot.kernelPackages = lib.mkForce pkgs-nvidia.linuxPackages_6_6;
}
```
With flakes (mine is a little non-standard but you should get the idea): https://github.com/gepbird/dotfiles/commit/ff8e5b5188293dc2575b69dac5baba4e7f63c45a
