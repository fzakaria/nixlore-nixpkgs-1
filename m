From: "arvigeus" <arvigeus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rog-control-center fails to start: NoGlutinConfigs
Date: Thu, 14 Mar 2024 06:21:40 +0000
Message-ID: <271793.c1996607348@nixpkgs.nixlore.dev>
In-Reply-To: <271793@nixpkgs.nixlore.dev>
References: <271793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271793#issuecomment-1996607348
X-GitHub-Login: arvigeus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TinBlock50 here's my config:

```nix
  disabledModules = [
    "services/hardware/supergfxd.nix"
    "services/hardware/asusd.nix"
  ];

  imports = [
    "${inputs.nixpkgs-unstable}/nixos/modules/services/hardware/supergfxd.nix"
    "${inputs.nixpkgs-unstable}/nixos/modules/services/hardware/asusd.nix"
  ];
  
  services.asusd = {
    # ...
    package = pkgs.unstable.asusctl;
  };
```
