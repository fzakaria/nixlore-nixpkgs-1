From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] TLS Support for Bacula
Date: Wed, 20 Dec 2023 02:07:01 +0000
Message-ID: <272865.rc1432170753@nixpkgs.nixlore.dev>
In-Reply-To: <272865.patch.e6eb5882fdda@nixpkgs.nixlore.dev>
References: <272865@nixpkgs.nixlore.dev> <272865.patch.e6eb5882fdda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272865#discussion_r1432170753
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bacula.nix b/nixos/modules/services/backup/bacula.nix
> @@ -108,13 +128,95 @@ let
> [...]
> +      };
> +      key = mkOption {
> +        type = types.str;
> +        description = mdDoc ''
> +          The full path and filename of a PEM encoded TLS
> +          private key. It must correspond to the TLS certificate.
> +        '';
> +      };

I think "path" describes "full path and filename" enough.
You can also probably use `types.path` instead of `types.str`.
