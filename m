From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams-for-linux: 1.3.22 -> 1.4.1
Date: Thu, 14 Dec 2023 12:08:36 +0000
Message-ID: <273932.rc1426635868@nixpkgs.nixlore.dev>
In-Reply-To: <273932.patch.7a9b7e9eec44@nixpkgs.nixlore.dev>
References: <273932@nixpkgs.nixlore.dev> <273932.patch.7a9b7e9eec44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273932#discussion_r1426635868
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix b/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix
> @@ -19,20 +19,23 @@
> [...]
>    offlineCache = fetchYarnDeps {
>      yarnLock = "${finalAttrs.src}/yarn.lock";
> -    hash = "sha256-ydhJXAvz3k6GwpnSL6brl9xFpb+ooi8Am89TkcE00hc=";
> +    hash = "sha256-EfdSwhndLtPLnDseSiRtNFYVPHZZoL+UsDA5QCitQ4o=";
>    };
>  
> +  # Upstream PR here: https://github.com/IsmaelMartinez/teams-for-linux/pull/1043
> +  patches = [ ./afterpack.patch ];

Thank you for this!

Do you think you could `fetchpatch` this patch from <https://github.com/IsmaelMartinez/teams-for-linux/commit/3533a72eaa7466e230ae0588ef2273e0ae7d75f2.diff>?
