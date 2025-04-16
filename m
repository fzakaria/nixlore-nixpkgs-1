From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/homepage-dashboard: Set ALLOWED_HOSTS env var.
Date: Wed, 16 Apr 2025 12:45:58 +0000
Message-ID: <399179.rc2046851097@nixpkgs.nixlore.dev>
In-Reply-To: <399179.patch.65f92138c1dc@nixpkgs.nixlore.dev>
References: <399179@nixpkgs.nixlore.dev> <399179.patch.65f92138c1dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399179#discussion_r2046851097
X-GitHub-Login: jnsgruk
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

Might I suggest adding a default here? In the upstream documentation, they state:

> `localhost:3000` and `127.0.0.1:3000` are always included, but you can add a domain or IP address to this list to allow that host such as `HOMEPAGE_ALLOWED_HOSTS=gethomepage.dev,192.168.1.2:1234`, etc.

This *would* be fine for us, except that the default port on NixOS is `8082`, so I'd suggest we set the default to `localhost:8082,127.0.0.1:8082` - what do you think?

(Probably also worth including this in the description for the option)
