From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] watchdogd: init at 4.0; add module
Date: Thu, 04 Jan 2024 01:24:25 +0000
Message-ID: <264552.rc1441176811@nixpkgs.nixlore.dev>
In-Reply-To: <264552.rc1441102809@nixpkgs.nixlore.dev>
References: <264552@nixpkgs.nixlore.dev> <264552.rc1441102809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264552#discussion_r1441176811
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/watchdogd.nix b/nixos/modules/services/monitoring/watchdogd.nix
> @@ -0,0 +1,121 @@
> [...]
> +      description = ''
> +        The high watermark level. Alert sent to log.
> +      '';
> +    } // optionalAttrs (defWarn != null) {
> +      default = defWarn;
> +    };
> +    critical = mkOption {
> +      type = types.ints.unsigned;

Good call! I completely overlooked the numbers types.
Thanks!
