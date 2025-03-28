From: "alexandru0-dev" <alexandru0-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Fri, 28 Mar 2025 08:56:17 +0000
Message-ID: <287923.c2760597508@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2760597508
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would be really interested to use qbittorrent-nox as a nix service. (and to have it be merged and official)

you can try it now actually already, that's how we are doing testing and giving feedback 

if you're using flakes you can do something like this:
```nix
# flake.nix
inputs.qbit.url = "github:fsnkty/nixpkgs/?ref=init-nixos-qbittorrent";
```
```nix
imports = [ "${inputs.qbit}/nixos/modules/services/torrent/qbittorrent.nix" ];
services.qbittorrent = {
   enable = true;
   # ... other settings
};
```
