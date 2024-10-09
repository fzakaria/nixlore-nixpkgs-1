From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale-cert: init
Date: Wed, 09 Oct 2024 20:36:50 +0000
Message-ID: <347579.rc1794194376@nixpkgs.nixlore.dev>
In-Reply-To: <347579.patch.c90fe8052d3c@nixpkgs.nixlore.dev>
References: <347579@nixpkgs.nixlore.dev> <347579.patch.c90fe8052d3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347579#discussion_r1794194376
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale-cert.nix b/nixos/modules/services/networking/tailscale-cert.nix
> @@ -0,0 +1,143 @@
> [...]
> +      example = "90d";
> +      description = "Ensure the certificate is valid for at least this duration. The output certificate is never expired if this option is `null` or 0, but the lifetime may vary. The maximum allowed min-validity depends on the CA";
> +    };
> +
> +    frequency = lib.mkOption {
> +      type = lib.types.str;
> +      default = "monthly";
> +      description = "How often to run the `tailscale cert` command";

Maybe mention that this uses the same syntax as OnCalendar from systemd timers?
