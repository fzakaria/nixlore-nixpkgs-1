From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale-cert: init
Date: Wed, 09 Oct 2024 20:40:57 +0000
Message-ID: <347579.rc1794198723@nixpkgs.nixlore.dev>
In-Reply-To: <347579.patch.c90fe8052d3c@nixpkgs.nixlore.dev>
References: <347579@nixpkgs.nixlore.dev> <347579.patch.c90fe8052d3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347579#discussion_r1794198723
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale-cert.nix b/nixos/modules/services/networking/tailscale-cert.nix
> @@ -0,0 +1,143 @@
> [...]
> +        Directory name under /var/lib/ where to store certificates and keys.
> +      '';
> +    };
> +
> +    certFile = lib.mkOption {
> +      type = lib.types.str;
> +      default = "${cfg.domain}.crt";
> +      defaultText = lib.literalExpression "config.${opt.domain}.crt";

Is the "config." prefix here (and in keyFile) intentional? If so, what purpose does it serve?

(type could be lib.types.path)
