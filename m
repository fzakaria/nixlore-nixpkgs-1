From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] shiori: 1.5.5 -> 1.7.0
Date: Mon, 24 Jun 2024 06:51:56 +0000
Message-ID: <307123.rc1650441121@nixpkgs.nixlore.dev>
In-Reply-To: <307123.patch.d6cf181343c0@nixpkgs.nixlore.dev>
References: <307123@nixpkgs.nixlore.dev> <307123.patch.d6cf181343c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307123#discussion_r1650441121
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/shiori.nix b/nixos/modules/services/web-apps/shiori.nix
> @@ -31,6 +31,20 @@ in {
> [...]
>        };
> +
> +      httpSecretKey = mkOption {
> +        type = types.str;
> +        example = "SuperSecretPassword";
> +        description =
> +          "When empty all sessions will be invalidated on server restart";
> +      };

Do you think you could make this take a file instead, and inject the contents into the environment variable on startup? It's not much more secure, but at least you won't have to leave the key in the nix store.

Also, it's probably better to represent *unset* as `null` instead of empty string.
