From: "dtgoitia" <dtgoitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `popcorntime` fails on start
Date: Thu, 07 Nov 2024 07:50:15 +0000
Message-ID: <354081.c2461541061@nixpkgs.nixlore.dev>
In-Reply-To: <354081@nixpkgs.nixlore.dev>
References: <354081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354081#issuecomment-2461541061
X-GitHub-Login: dtgoitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pinning `popcorntime` package to c3997c9525ed62c4cf4195e5ca27440a083476d5 solves the problem.

see flake.nix
```nix
{
  description = "My user-level packages for myusername@myhost";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs-popcorntime.url = "github:NixOS/nixpkgs/c3997c9525ed62c4cf4195e5ca27440a083476d5";
  };

  outputs = {
    self,
    nixpkgs,
    nixpkgs-popcorntime,
  }: let
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
    pkgs-popcorntime = nixpkgs-popcorntime.legacyPackages.${system};
  in {
    packages.${system}.default = pkgs.buildEnv {
      name = "my-declaratively-installed-packages";
      paths = with pkgs; [
        alejandra
        ngrok
        jq
        jump
        pkgs-popcorntime.popcorntime
        vlc
        yq
      ];
    };
  };
}
```
