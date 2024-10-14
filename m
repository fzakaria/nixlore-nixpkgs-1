From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Remove ineffective capability grants.
Date: Mon, 14 Oct 2024 13:44:58 +0000
Message-ID: <333533.rc1799540969@nixpkgs.nixlore.dev>
In-Reply-To: <333533.patch.cb10fe8aaf43@nixpkgs.nixlore.dev>
References: <333533@nixpkgs.nixlore.dev> <333533.patch.cb10fe8aaf43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333533#discussion_r1799540969
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -364,9 +364,6 @@ in
>          SystemCallFilter = defaultServiceConfig.SystemCallFilter ++ [ "@setuid mbind" ];
>          # Needs to serve web page
>          PrivateNetwork = false;
> -      } // lib.optionalAttrs (cfg.port < 1024) {
> -        AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
> -        CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];

Paperless is actually run without `PrivateUsers`. See line 359.
