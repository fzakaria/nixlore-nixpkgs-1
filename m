From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mjolnir: add configuration options for native encryption
Date: Sat, 08 Mar 2025 23:30:57 +0000
Message-ID: <358219.rc1986175874@nixpkgs.nixlore.dev>
In-Reply-To: <358219.patch.e3b7e79298be@nixpkgs.nixlore.dev>
References: <358219@nixpkgs.nixlore.dev> <358219.patch.e3b7e79298be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358219#discussion_r1986175874
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mjolnir.nix b/nixos/modules/services/matrix/mjolnir.nix
> @@ -81,6 +88,17 @@ in
> [...]
> +    };
> +    passwordFile = lib.mkOption {
> +      type = with lib.types; nullOr path;
> +      default = null;
> +      description = ''
> +        File containing the matrix password for the `mjolnir` user.
> +
> +        Required when encryption or pantalaimon is enabled.

The move of `passwordFile` to the top-level is nice but we need at least a `lib.mkRenamedOptionModule` to make users aware of the change.
