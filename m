From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-upgrade.service and nixos-rebuild-switch-configuration.service (system.autoUpgrade) hang and do not exit
Date: Fri, 07 Nov 2025 16:03:30 +0000
Message-ID: <347315.c3503396097@nixpkgs.nixlore.dev>
In-Reply-To: <347315@nixpkgs.nixlore.dev>
References: <347315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347315#issuecomment-3503396097
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I today found on a non-flake system that `nixos-upgrade.service` was hanging for 3 days; this also hung all other operations (e.g. `nixos-rebuild switch`, `nix-copy-closure --from` simply not doing anything).

Last log line of `nixos-upgrade.service`:
```
Nov 03 10:03:09 hp2 nixos-upgrade-start[2791975]: copying path '/nix/store/9giznjfmbh4fr8yzvgkw4yk4czywn0p8-chromium-142.0.7444.59' from 'https://cache.nixos.org'...
```
`systemctl status nixos-upgrade.service`:
```
● nixos-upgrade.service - NixOS Upgrade
     Loaded: loaded (/etc/systemd/system/nixos-upgrade.service; linked; preset: ignored)
     Active: activating (start) since Mon 2025-11-03 04:40:00 UTC; 4 days ago
        Job: 270954
 Invocation: f1c41c7c69fa416cb547512a0300c464
TriggeredBy: ● nixos-upgrade.timer
   Main PID: 2791091 (nixos-upgrade-s)
         IP: 2.5G in, 70.7M out
         IO: 285.1M read, 0B written
      Tasks: 10 (limit: 19123)
     Memory: 1.7G (peak: 3G)
        CPU: 38min 10.965s
     CGroup: /system.slice/nixos-upgrade.service
             ├─2791091 /nix/store/cfqbabpc7xwg8akbcchqbq3cai6qq2vs-bash-5.2p37/bin/bash /nix/store/55n64vhcip86nf2jcav8w1428fk86gy1-unit-script-nixos-upgrade-start/bin/nixos-upgrade-start
             ├─2791092 /nix/store/l9k32vj2aczxw62134j1x0dsh569jz2l-bash-5.2p37/bin/bash /nix/store/6iz8hgfdhc79805pbcv4fg0fya4222zw-nixos-rebuild/bin/nixos-rebuild switch --no-build-output >
             ├─2791974 /nix/store/l9k32vj2aczxw62134j1x0dsh569jz2l-bash-5.2p37/bin/bash /nix/store/6iz8hgfdhc79805pbcv4fg0fya4222zw-nixos-rebuild/bin/nixos-rebuild switch --no-build-output >
             └─2791975 nix-build "<nixpkgs/nixos>" --no-out-link -A system --no-build-output
```
