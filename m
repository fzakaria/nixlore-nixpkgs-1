From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/xkb: extract from xserver
Date: Thu, 02 May 2024 09:05:59 +0000
Message-ID: <308475.rc1587308326@nixpkgs.nixlore.dev>
In-Reply-To: <308475.patch.8325c515a5b3@nixpkgs.nixlore.dev>
References: <308475@nixpkgs.nixlore.dev> <308475.patch.8325c515a5b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308475#discussion_r1587308326
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -174,29 +174,28 @@ in
> [...]
> -        sinceRelease = 2311;
>          from = [ "services" "xserver" "xkbDir" ];
> -        to = [ "services" "xserver" "xkb" "dir" ];
> +        to = [ "services" "xkb" "dir" ];
> +      })
> +      (lib.mkRenamedOptionModuleWith {
> +        from = [ "services" "xserver" "extraLayouts" ];
> +        to = [ "services" "xkb" "extraLayouts" ];

TODO: verify that this list is complete
