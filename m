From: "feathecutie" <feathecutie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Tue, 28 May 2024 15:06:31 +0000
Message-ID: <287923.c2135465203@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2135465203
X-GitHub-Login: feathecutie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, regarding the last "nice to have":

I just hacked together a tool that takes a plain text password and outputs the weird qBittorrent password format: https://codeberg.org/feathecutie/qbittorrent_password

I tested that this works using the qBittorrent GUI lock password as I currently don't have a webUI set up, but I haven't tried integrating it into Nix yet and using this tool in an official option would probably require upstreaming it into nixpkgs, so I'd understand if that's too much effort.

Note that as far as I know, the only way of using this in a NixOS option without the plain text password ending up in the Nix store is generating the password hash at runtime in the start script of the service and then setting the generated string as an environment variable to configure qBittorrent with.
Alternatively, there could simply be no support of automatically hashing the password and users could be recommended to use this tool (or simply run qBittorrent, as is already the case) to generate the hashed password themselves and then provide the generated string as the config value.
