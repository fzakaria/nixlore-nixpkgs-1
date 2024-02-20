From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Tue, 20 Feb 2024 04:34:55 +0000
Message-ID: <287923.c1953474238@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-1953474238
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Afaik, it is possible to pass in the webui and torrenting port via command line arguments, and I assume these arguments take precedence over other configuration options. This should let us implement openFirewall without forcing users to use the declarative config.

thank you for pointing this out!

> CapabilityBoundingSet is an allowlist, the strictest setting is just the empty string. Although, given that we 1) don't run qbittorrent as root, 2) set NoNewPrivileges, 3) don't set AmbientCapabilities, omitting it entirely is probably fine.

I don't see why we wouldn't set it regardless personally, leaving it empty seems to do nothing as according to `systemd-analyze security qbittorrent` on my system.

> This comment in the upstream PR mentions adding torrents through the command line. Not sure if this is actually true.

good enough reason to me to disable it for now, left that link there as a comment for reference.

> I don't think ProtectSystem should be enabled here. It will break users with per-category/torrent save paths, no matter what.

was hoping this wouldn't be the case but given i have no clue how to solve it myself ill admit defeat and return to "full"

> imo, we don't need lock down every option by default. Users that want to further harden their system can easily add these options in their own nixos configuration.

I agree to some extent, id much rather every service does at least up to "breaks as little as possible"


TYVM for your response this largely solves the roadblocks.
proper testing and ensuring it fits contributing to go.. ~~other than that type~~

tho I have noticed qbit is now unable to figure the systems IP, its still able to connect, I'm unsure if this breaks anything
