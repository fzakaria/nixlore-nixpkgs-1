From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Create qbittorrent-nox service
Date: Tue, 06 Feb 2024 08:06:24 +0000
Message-ID: <279716.c1928974757@nixpkgs.nixlore.dev>
In-Reply-To: <279716@nixpkgs.nixlore.dev>
References: <279716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279716#issuecomment-1928974757
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems i should have looked harder before i started on this, see https://github.com/NixOS/nixpkgs/compare/master...nu-nu-ko:nixpkgs:init-nixos-qbittorrent
differences between our work now are
1. qBittorrent.conf options thanks to `gendeepINI` ( thanks [eclairevoyant](https://github.com/eclairevoyant) )
2. I'm missing `openFirewall` ( i want to include in config values here )
3. I'm missing a type for the configs options.
4. I'm missing any tests and docs additions.
5. I apply much more service hardening. ( the rw paths will obviously need to become as set in the service options / the defaults. ) for a exposure level of 1.1

I'll draft my own PR if I can get `openFirewall`  and rw paths setting done in an acceptable way myself.
open to however you may want to work with this or not, would love to have the config options available with nix instead of expecting the user to write a file out themselves etc.

as reference for how my module can be used right now i have a working use case in my systems repo [here](https://github.com/nu-nu-ko/crystal/blob/main/mods/services/qbit.nix)

would also appreciate your insight as another current qbit user / someone who wants a service module for it.
as well as testing on `aarch-64`
