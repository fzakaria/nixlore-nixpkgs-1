From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Remove ineffective capability grants.
Date: Wed, 06 Nov 2024 07:11:05 +0000
Message-ID: <333533.rc1830492971@nixpkgs.nixlore.dev>
In-Reply-To: <333533.rc1799540969@nixpkgs.nixlore.dev>
References: <333533@nixpkgs.nixlore.dev> <333533.rc1799540969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333533#discussion_r1830492971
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

Oops, sorry, you are right. Thanks for the clarification and sorry for taking so long to followup on this.
