From: "Doosty" <Doosty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: validate NixOS config path in target host
Date: Sun, 22 Jun 2025 15:29:58 +0000
Message-ID: <419006.c2994277564@nixpkgs.nixlore.dev>
In-Reply-To: <419006@nixpkgs.nixlore.dev>
References: <419006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419006#issuecomment-2994277564
X-GitHub-Login: Doosty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to work for me, when it [did not before](https://github.com/NixOS/nixpkgs/issues/418868#issuecomment-2994205414) 
```sh
❯ nix run github:thiagokokada/nixpkgs/0f6624e21a7300a11029507e7c6638a7689ff5a5#nixos-rebuild-ng -- switch --flake .#vmcloud-server --target-host root@MYIP --build-host root@MYIP  --show-trace
building the system configuration...
copying 0 paths...
activating the configuration...
setting up /etc...
reloading user units for myuser...
reloading user units for root...
restarting sysinit-reactivation.target
reloading the following units: dbus.service
Done. The new configuration is /nix/store/91f1vyhys9c2ywn2ak311pjiq6rxvkzj-nixos-system-vmcloud-server-25.11.20250619.08f2208
```
