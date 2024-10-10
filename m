From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale-cert: init
Date: Thu, 10 Oct 2024 09:21:49 +0000
Message-ID: <347579.rc1795045644@nixpkgs.nixlore.dev>
In-Reply-To: <347579.rc1794191160@nixpkgs.nixlore.dev>
References: <347579@nixpkgs.nixlore.dev> <347579.rc1794191160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347579#discussion_r1795045644
X-GitHub-Login: asymmetric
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

Yeah exactly, I wanted to use `StateDirectory` for automatic state/perms management, and allowing any path here would break out of that.
