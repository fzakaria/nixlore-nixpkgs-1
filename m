From: "gabevenberg" <gabevenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/homepage-dashboard: Set ALLOWED_HOSTS env var.
Date: Wed, 16 Apr 2025 15:28:06 +0000
Message-ID: <399179.rc2047190012@nixpkgs.nixlore.dev>
In-Reply-To: <399179.rc2046851097@nixpkgs.nixlore.dev>
References: <399179@nixpkgs.nixlore.dev> <399179.rc2046851097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399179#discussion_r2047190012
X-GitHub-Login: gabevenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/homepage-dashboard.nix b/nixos/modules/services/misc/homepage-dashboard.nix
> @@ -29,6 +28,16 @@ in
>          description = "Port for Homepage to bind to.";
>        };
>  
> +      allowedHosts = lib.mkOption {
> +        type = lib.types.str;
> +        description = ''

Set the default to your suggestion.

If we wanted to make this a non-breaking change, we could also set the default to `"*"`, but the docs explicitly warn against that.
