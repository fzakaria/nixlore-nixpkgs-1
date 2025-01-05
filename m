From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fontsdir: fix cross
Date: Sun, 05 Jan 2025 18:03:46 +0000
Message-ID: <371049.c2571705997@nixpkgs.nixlore.dev>
In-Reply-To: <371049@nixpkgs.nixlore.dev>
References: <371049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371049#issuecomment-2571705997
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
let
  nixpkgs = builtins.getFlake "github:nixos/nixpkgs/d29ab98cd4a70a387b8ceea3e930b3340d41ac5a";
in
builtins.head (
  builtins.filter (drv: drv.name == "X11-fonts")
    (import "${nixpkgs}/nixos/lib/eval-config.nix" {
      modules = [
        {
          fonts.fontDir.enable = true;
          boot.isContainer = true;
          nixpkgs.crossSystem = { system = "riscv64-linux"; };
          nixpkgs.localSystem = { system = "aarch64-linux"; };
        }
      ];
    }).config.environment.systemPackages
)
```
I made a reproducer based on what you had and it does produce the same error.
