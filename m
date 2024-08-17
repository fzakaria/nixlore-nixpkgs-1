From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tuxedo-drivers: init at 4.6.1
Date: Sat, 17 Aug 2024 13:30:49 +0000
Message-ID: <293017.c2294860407@nixpkgs.nixlore.dev>
In-Reply-To: <293017@nixpkgs.nixlore.dev>
References: <293017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293017#issuecomment-2294860407
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CutestNekoAqua : I found out:
in `flake.nix` add 

`tuxedo.url = "github:CutestNekoAqua/nixpkgs?ref=76427d3992c7a2a3293485d8322b98730afd20db"`

 in `configuration.nix`
```nix 

disabledModules = [
    "hardware/tuxedo-keyboard.nix"
  ];
import = [
"${inputs.tuxedo}/nixos/modules/hardware/tuxedo-drivers.nix"
...
];
```
