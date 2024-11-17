From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Sun, 17 Nov 2024 11:03:23 +0000
Message-ID: <353651.rc1845409953@nixpkgs.nixlore.dev>
In-Reply-To: <353651.rc1828342711@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev> <353651.rc1828342711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#discussion_r1845409953
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/conduwuit.nix b/nixos/modules/services/matrix/conduwuit.nix
> @@ -0,0 +1,165 @@
> [...]
> +          global.trusted_servers = lib.mkOption {
> +            type = lib.types.listOf lib.types.str;
> +            default = [ "matrix.org" ];
> +            description = "Servers trusted with signing server keys.";
> +          };
> +          global.address = lib.mkOption {
> +            type = lib.types.str;
> +            default = "::1";

Done, and I also added an assertion that ensures you cannot set both at the same time.
