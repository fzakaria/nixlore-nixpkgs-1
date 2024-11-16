From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xppen_{3,4}: init at {3.4.9-240607,4.0.7-250117}; nixos/xppen: init
Date: Sat, 16 Nov 2024 23:37:28 +0000
Message-ID: <351647.c2480851558@nixpkgs.nixlore.dev>
In-Reply-To: <351647@nixpkgs.nixlore.dev>
References: <351647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351647#issuecomment-2480851558
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @gepbird, Is there any way to specifically use just the portion needed for the xppen app for the time being with the official unstable branch of nixpkgs? At the moment my system is still using your branch so I'm stuck at the version you built upon. Sorry to bother you, still a little fresh with NixOS so I'm not sure how to do this (if possible).

@damiankorcz  Yes, see https://wiki.nixos.org/wiki/Nixpkgs/Reviewing_changes.

Specifically with this PR and flakes, this is how I'd do it:

```nix
# file: flake.nix
{
  inputs = {
    # nixpkgs and other flakes
    xppen-pr = {
      url = "github:gepbird/nixpkgs/xppen-init-v3-v4-nixos-module";
    };
  };

  outputs = ...
}
```

```nix
# file: configuration.nix
{ pkgs, inputs, ... }:

{
  # your other configurations
  imports = [
    (import "${inputs.xppen-pr}/nixos/modules/programs/xppen.nix")
  ];

  programs.xppen = {
    enable = true;
    package = (import inputs.xppen-pr { }).xppen_3;
  };
}
```

If you're still unsure, feel free to ask again and share your dotfiles, I remember struggling with these a lot when I started :)
