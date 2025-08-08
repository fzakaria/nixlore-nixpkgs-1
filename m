From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xppen_{3,4}: init at {3.4.9-240607,4.0.7-250117}; nixos/xppen: init
Date: Fri, 08 Aug 2025 08:00:28 +0000
Message-ID: <351647.c3166924121@nixpkgs.nixlore.dev>
In-Reply-To: <351647@nixpkgs.nixlore.dev>
References: <351647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351647#issuecomment-3166924121
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed merge conflicts.

@damiankorcz I really appreciate your testing feedback, but unfortunately I don't have the time, skills and tablets to debug and resolve it. I think most of the driver is usable without that and it's not a blocker. Anyone knowledgeable feel free to open a PR to my branch or later a follow-up :)

@PlushIrony thanks for the ping, I kinda forgot about this. As an alternative until it's not merged, you have a some options to use it:
1. (self plug) if you are using flakes, in my opinion the easiest is [installing nixpkgs-patcher](https://github.com/gepbird/nixpkgs-patcher?tab=readme-ov-file#install-nixpkgs-patcher) and adding this PR as a patch:

```nix
# file: flake.nix
{
  inputs.nixpkgs-patch-add-xppen = {
    url = "https://github.com/NixOS/nixpkgs/pull/351647.diff";
    flake = false;
  };
  # your other inputs like nixpkgs, nixpkgs-patcher
  # your nixos config output
}
```

```nix
# file: configuration.nix
{ pkgs, lib, ... }:

{
  programs.xppen = {
    enable = true;
    # by default you get the version 4 driver, if you want the version 3:
    # package = pkgs.xppen_3;
  };

  # your other configuration
}
```

2. if you are using channels (this is the default after a fresh NixOS installation), then I believe this should work:

```nix
# file: /etc/nixos/configuration.nix
{ pkgs, lib, ... }:

let
  nixpkgs-xppen = builtins.fetchTarball {
    url = "https://github.com/gepbird/nixpkgs/archive/xppen-init-v3-v4-nixos-module.tar.gz";
    sha256 = ""; # you will get an error message with wrong hash, insert that hash here
  };
  pkgs-xppen = import nixpkgs-xppen {
    system = "x86_64-linux";
    config.allowUnfree = true;
  };
in
{
  imports = [
    "${nixpkgs-xppen}/nixos/modules/programs/xppen.nix"
  ];

  programs.xppen = {
    enable = true;
    # by default you get the version 4 driver, if you want the version 3:
    # package = pkgs-xppen.xppen_3;
  };

  # your other configuration
}
