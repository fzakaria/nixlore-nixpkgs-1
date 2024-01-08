From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bootspec: do not render initrd secrets needlessly
Date: Mon, 08 Jan 2024 02:34:41 +0000
Message-ID: <278609.c1880310532@nixpkgs.nixlore.dev>
In-Reply-To: <278609@nixpkgs.nixlore.dev>
References: <278609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278609#issuecomment-1880310532
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after this PR i can not switch into commits before this
```
sudo nixos-rebuild boot --flake .
Traceback (most recent call last):
  File "/nix/store/xznxfas4x3syacx53gcjpiv0k07xfg85-systemd-boot", line 344, in <module>
    main()
  File "/nix/store/xznxfas4x3syacx53gcjpiv0k07xfg85-systemd-boot", line 332, in main
    install_bootloader(args)
  File "/nix/store/xznxfas4x3syacx53gcjpiv0k07xfg85-systemd-boot", line 288, in install_bootloader
    remove_old_entries(gens)
  File "/nix/store/xznxfas4x3syacx53gcjpiv0k07xfg85-systemd-boot", line 197, in remove_old_entries
    bootspec = get_bootspec(gen.profile, gen.generation)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/xznxfas4x3syacx53gcjpiv0k07xfg85-systemd-boot", line 105, in get_bootspec
    return bootspec_from_json(bootspec_json)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/xznxfas4x3syacx53gcjpiv0k07xfg85-systemd-boot", line 110, in bootspec_from_json
    return BootSpec(**bootspec_json['org.nixos.bootspec.v1'], specialisations=specialisations)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
TypeError: BootSpec.__init__() missing 1 required positional argument: 'initrdSecrets'
warning: error(s) occurred while switching to the new configuration
```
