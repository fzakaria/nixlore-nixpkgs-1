From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Thu, 04 Jan 2024 07:55:07 +0000
Message-ID: <278454.rc1441436811@nixpkgs.nixlore.dev>
In-Reply-To: <278454.rc1440430581@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.rc1440430581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1441436811
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mealie.nix b/nixos/modules/services/web-apps/mealie.nix
> @@ -0,0 +1,108 @@
> [...]
> +      default = 9000;
> +      description = "Port on which to serve the Mealie service";
> +    };
> +
> +    protocol = lib.mkOption {
> +      type = lib.types.str;
> +      default = "http";
> +      description = "Protocol to use to serve the service";

Yeah, that's to generate the `HOST_URL` env var, in the form `${protocol}://${host}:${toString port}`
