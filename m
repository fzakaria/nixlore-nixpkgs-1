From: "Assistant" <Assistant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncplay: add missing options
Date: Mon, 02 Sep 2024 22:14:38 +0000
Message-ID: <338579.rc1741267164@nixpkgs.nixlore.dev>
In-Reply-To: <338579.rc1741262460@nixpkgs.nixlore.dev>
References: <338579@nixpkgs.nixlore.dev> <338579.rc1741262460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338579#discussion_r1741267164
X-GitHub-Login: Assistant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncplay.nix b/nixos/modules/services/networking/syncplay.nix
> @@ -7,18 +7,37 @@ let
> [...]
> +      [ "--permanent-rooms-file" "${pkgs.writeText "perm" (builtins.concatStringsSep "\n" cfg.permanentRooms)}" ]
> +    ++ optionals (cfg.permanentRoomsFile != null) [ "--permanent-rooms-file" cfg.permanentRoomsFile ]
> +    ++ [ "--max-chat-message-length" cfg.maxMessageLength ]
> +    ++ [ "--max-username-length" cfg.maxUsernameLength ]
> +    ++ optionals (cfg.statsDB != null) [ "--stats-db-file" cfg.statsDB ]
>      ++ optionals (cfg.certDir != null) [ "--tls" cfg.certDir ]
> +    ++ optionals cfg.IPv4Only [ "--ipv4-only" ]
> +    ++ optionals cfg.IPv6Only [ "--ipv6-only" ]

Should the instances where the `IP` isn't at the start be `interfaceIPv4` or `interfaceIpv4`?
