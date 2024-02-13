From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ft: add systemd hardening helpers
Date: Tue, 13 Feb 2024 12:15:52 +0000
Message-ID: <288418.rc1487747020@nixpkgs.nixlore.dev>
In-Reply-To: <288418.patch.3011b7708b26@nixpkgs.nixlore.dev>
References: <288418@nixpkgs.nixlore.dev> <288418.patch.3011b7708b26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288418#discussion_r1487747020
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/systemd-harden.nix b/nixos/modules/security/systemd-harden.nix
> @@ -0,0 +1,115 @@
> [...]
> +
> +        ipSockets = lib.mkOption {
> +          type = types.bool;
> +          default = false;
> +          description = lib.mdDoc ''
> +          Allow using AF_INET and AF_INET6
> +          '';
> +        };

The options are a bit inconsistent. Some are positive (enable, activate, do) and others negative (disable, only, deactivate, restrict).

This should either be a negative option too (i.e. `noIpSockets`) or all the other options should be flipped to be positive.

Usually, I'd prefer positive options over negative options but I could see the case for negative options specifically for the case of enabling hardening.

OTOH, I think there could be merit in treating our little abstraction like a permissions system for which positive options would fit better.
