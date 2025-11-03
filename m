From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Allow disabling initial admin user creation on Nextcloud >= 32
Date: Mon, 03 Nov 2025 19:31:45 +0000
Message-ID: <418378.rc2487626657@nixpkgs.nixlore.dev>
In-Reply-To: <418378.rc2487385900@nixpkgs.nixlore.dev>
References: <418378@nixpkgs.nixlore.dev> <418378.rc2487385900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418378#discussion_r2487626657
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -653,7 +653,7 @@ in
>          '';
>        };
>        adminpassFile = lib.mkOption {
> -        type = lib.types.str;
> +        type = lib.types.nullOr lib.types.str;

We're planning to just remove these options for 26.05, since these values are only used during the installation and the username and password are never updated later on.
