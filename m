From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale-cert: init
Date: Wed, 09 Oct 2024 20:33:39 +0000
Message-ID: <347579.rc1794191160@nixpkgs.nixlore.dev>
In-Reply-To: <347579.patch.c90fe8052d3c@nixpkgs.nixlore.dev>
References: <347579@nixpkgs.nixlore.dev> <347579.patch.c90fe8052d3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347579#discussion_r1794191160
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale-cert.nix b/nixos/modules/services/networking/tailscale-cert.nix
> @@ -0,0 +1,143 @@
> [...]
> +
> +    dataDir = lib.mkOption {
> +      type = lib.types.str;
> +      default = "tailscale-cert";
> +      description = ''
> +        Directory name under /var/lib/ where to store certificates and keys.
> +      '';
> +    };

Maybe we could just make this a `lib.types.path` and set the default to `/var/lib/tailscale-cert`? This way we don't enforce the prefix.

EDIT: not sure how this works with StateDirectory usage below
