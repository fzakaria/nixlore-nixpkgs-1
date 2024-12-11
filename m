From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastapi-dls: init
Date: Wed, 11 Dec 2024 15:11:23 +0000
Message-ID: <358647.rc1880382495@nixpkgs.nixlore.dev>
In-Reply-To: <358647.rc1880043944@nixpkgs.nixlore.dev>
References: <358647@nixpkgs.nixlore.dev> <358647.rc1880043944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358647#discussion_r1880382495
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/fastapi-dls.nix b/nixos/modules/services/misc/fastapi-dls.nix
> @@ -0,0 +1,133 @@
> [...]
> +        type = lib.types.str;
> +        default = "127.0.0.1";
> +        description = "The IP address on which `fastapi-dls` listens.";
> +      };
> +
> +      listenPort = lib.mkOption {
> +        type = lib.types.port;
> +        default = 443;

Upstream does use 443 though:
https://git.collinwebdesigns.de/oscar.krause/fastapi-dls/-/blob/main/.DEBIAN/env.default?ref_type=heads#L6
https://git.collinwebdesigns.de/oscar.krause/fastapi-dls/-/blob/main/Dockerfile?ref_type=heads#L21
