From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tuxedo-drivers: init at 4.6.1
Date: Tue, 27 Aug 2024 07:10:51 +0000
Message-ID: <293017.c2311738864@nixpkgs.nixlore.dev>
In-Reply-To: <293017@nixpkgs.nixlore.dev>
References: <293017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293017#issuecomment-2311738864
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
  disabledModules = [
    "hardware/tuxedo-keyboard.nix"
    "services/hardware/tuxedo-rs.nix"
  ];

  imports = [
    # Testing PR 293017
    "${inputs.tuxedo}/nixos/modules/hardware/tuxedo-drivers.nix"
    "${inputs.tuxedo}/nixos/modules/services/hardware/tuxedo-rs.nix"
...
```

and then somewhere I do:
```nix
hardware.tuxedo-drivers.enable = true;
  hardware.tuxedo-rs = {
    enable = true;
    tailor-gui.enable = true;
  };
```

@CutestNekoAqua : I still have problems using this, how do you enable this modification over NixOS?

```text
      at /nix/store/ch5lqh5klkjnf7iiik2hvnvx3qy3bgbw-source/nixos/modules/hardware/tuxedo-drivers.nix:7:20:
┃
┃             6|   cfg = config.hardware.tuxedo-drivers;
┃             7|   tuxedo-drivers = config.boot.kernelPackages.tuxedo-drivers;
┃              |                    ^
┃             8| in
```
How do I make this `config.boot.kernelPackages.tuxedo-drivers` also available?
