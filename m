From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Mon, 19 Feb 2024 01:34:51 +0000
Message-ID: <287923.r1887410717@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#pullrequestreview-1887410717
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Afaik, it is possible to pass in the webui and torrenting port via command line arguments, and I assume these arguments take precedence over other configuration options. This should let us implement `openFirewall` without forcing users to use the declarative config.

> a better way to set CapabilityBoundingSet and SystemCallFilter to restrict all.

`CapabilityBoundingSet` is an allowlist, the strictest setting is just the empty string. Although, given that we 1) don't run qbittorrent as root, 2) set NoNewPrivileges, 3) don't set `AmbientCapabilities`, omitting it entirely is probably fine.

I personally think `@system-service` is a good enough default for `SystemCallFilter`.

> I don't understand why it sets PrivateTmp to false

This [comment](https://github.com/qbittorrent/qBittorrent/pull/6806#discussion_r121478661) in the upstream PR mentions adding torrents through the command line. Not sure if this is actually true.

> ProtectSystem needs to be disabled if we aren't using declaritiveConfig

I don't think `ProtectSystem` should be enabled here. It will break users with per-category/torrent save paths, no matter what.

imo, we don't need lock down every option by default. Users that want to further harden their system can easily add these options in their own nixos configuration.
