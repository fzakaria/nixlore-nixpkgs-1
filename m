From: "gabevenberg" <gabevenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/homepage-dashboard: Set ALLOWED_HOSTS env var.
Date: Wed, 16 Apr 2025 14:32:02 +0000
Message-ID: <399179.rc2047074738@nixpkgs.nixlore.dev>
In-Reply-To: <399179.rc2046851097@nixpkgs.nixlore.dev>
References: <399179@nixpkgs.nixlore.dev> <399179.rc2046851097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399179#discussion_r2047074738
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

Hmm. Your right, but on the other hand, 99% of the time, id rather the build to fail rather than the failure to only be apparent after deployment. If this is unset and your not accessing it through localhost, (even through a reverse proxy, it looks at the `host` header), the service will refuse to load any page. Thats something I feel like we should check for at build time, and by excluding a default, it does exactly that.
