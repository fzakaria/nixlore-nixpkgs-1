From: "gnull" <gnull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: immich on aarch64-linux
Date: Fri, 18 Oct 2024 07:38:45 +0000
Message-ID: <347911.c2421666966@nixpkgs.nixlore.dev>
In-Reply-To: <347911@nixpkgs.nixlore.dev>
References: <347911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347911#issuecomment-2421666966
X-GitHub-Login: gnull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@no-mood my import looks slightly different. I don't know if it's relevant, but here's the full snippet that ended up working for me (there's probably some redundancies there):
```nix
{ config, lib, pkgs, ... } @ args:
  let
    unstable = import <nixos-unstable> { config = { allowUnfree = true; allowBroken = true; }; };
  in
{
  imports =
    [ # ...
      (
        import <nixos-unstable/nixos/modules/services/web-apps/immich.nix> (
          args // { pkgs = unstable.pkgs; }
        )
      )
    ];

  services.immich = {
    enable = true;
    machine-learning.enable = false;
    package = unstable.immich;
    host = "0.0.0.0";
    openFirewall = false;
    mediaLocation = "…";
    secretsFile = "…";
    database.createDB = true;
  };
  services.postgresql.package = unstable.postgresql;

  nixpkgs.config.allowUnfree = true;
  nixpkgs.config.allowBroken = true;
}
```
(I disabled machine-learning as my board was running out of memory when building it.)
