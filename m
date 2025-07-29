From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Tue, 29 Jul 2025 15:08:16 +0000
Message-ID: <287923.c3132970461@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-3132970461
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those who can't wait for the module to be backported, you can always import it from the unstable branch to your config. I am assuming you are using flake and have an unstable entry in the inputs:
```nix
nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
```
and you are passing the inputs to your config with `specialArgs`.


Then you can casually import the needed module:
```nix
imports = [
  "${inputs.nixpkgs-unstable.outPath}/nixos/modules/services/torrent/qbittorrent.nix"
];
```
The only problem could be that `pkgs.vuetorrent` is out of date for this config, but I highly doubt that.

When the time comes, you can just remove the `imports` entry for the qbittorrent.nix file and you are using the service from the "main" branch you configured.
