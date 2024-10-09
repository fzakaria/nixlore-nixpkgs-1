From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/garage: Adding LoadCredential and default rpc_bind_addr
Date: Wed, 09 Oct 2024 20:03:33 +0000
Message-ID: <300100.rc1794158640@nixpkgs.nixlore.dev>
In-Reply-To: <300100.patch.8ea634670dd0@nixpkgs.nixlore.dev>
References: <300100@nixpkgs.nixlore.dev> <300100.patch.8ea634670dd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300100#discussion_r1794158640
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/garage.nix b/nixos/modules/services/web-servers/garage.nix
> @@ -53,24 +59,21 @@ in
>              description = "The main data storage, put this on your large storage (e.g. high capacity HDD)";
>            };
> 
> -          replication_mode = mkOption {
> -            default = "none";
> -            type = types.enum ([ "none" "1" "2" "3" "2-dangerous" "3-dangerous" "3-degraded" 1 2 3 ]);
> -            apply = v: toString v;
> -            description = "Garage replication mode, defaults to none, see: <https://garagehq.deuxfleurs.fr/documentation/reference-manual/configuration/#replication-mode> for reference.";

Removed options should get a corresponding removal warning using `lib.mkRemovedOptionModule`.
