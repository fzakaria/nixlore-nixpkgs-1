From: "PlushIrony" <PlushIrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xppen_{3,4}: init at {3.4.9-240607,4.0.7-250117}; nixos/xppen: init
Date: Fri, 08 Aug 2025 08:56:58 +0000
Message-ID: <351647.c3167085862@nixpkgs.nixlore.dev>
In-Reply-To: <351647@nixpkgs.nixlore.dev>
References: <351647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351647#issuecomment-3167085862
X-GitHub-Login: PlushIrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gepbird 
I am having trouble implementing your second suggestion, I am importing the following file into my config but when I try to build I get `error: xppen_4 cannot be found in pkgs`

`configuration.nix`
```
{ config, ... }:

{
    imports = [
        # various modules
        ./modules/devices/xp-pen.nix
    ];
}
```
`xp-pen.nix`
```
{ pkgs, lib, ... }:

let
    nixpkgs-xppen = builtins.fetchTarball {
        url = "https://github.com/gepbird/nixpkgs/archive/xppen-init-v3-v4-nixos-module.tar.gz";
        sha256 = "sha256:021szj48piyvb3aj3qivh29zfg4f7xgpxhsa93sg5w47c54j10r7";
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

    programs.xppen.enable = true;
}
```
