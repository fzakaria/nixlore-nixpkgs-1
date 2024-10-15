From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Remove ineffective capability grants.
Date: Tue, 15 Oct 2024 19:39:35 +0000
Message-ID: <333533.rc1801812517@nixpkgs.nixlore.dev>
In-Reply-To: <333533.rc1799540969@nixpkgs.nixlore.dev>
References: <333533@nixpkgs.nixlore.dev> <333533.rc1799540969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333533#discussion_r1801812517
X-GitHub-Login: eduarrrd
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

Can you elaborate? I'm not seeing it. It's set in the defaultServiceConfig (line 61) and not overridden within paperless-web. In case you meant the `serviceConfig.User`, that's orthogonal to PrivateUsers=:

> If true, sets up a new user namespace for the executed processes and configures a minimal user and group mapping, that maps the "root" user and group as well as the unit's own user and group to themselves and everything else to the "nobody" user and group.
