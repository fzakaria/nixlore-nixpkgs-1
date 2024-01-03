From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] watchdogd: init at 4.0; add module
Date: Wed, 03 Jan 2024 22:58:02 +0000
Message-ID: <264552.rc1441065477@nixpkgs.nixlore.dev>
In-Reply-To: <264552.rc1441006265@nixpkgs.nixlore.dev>
References: <264552@nixpkgs.nixlore.dev> <264552.rc1441006265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264552#discussion_r1441065477
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/watchdogd.nix b/nixos/modules/services/monitoring/watchdogd.nix
> @@ -0,0 +1,113 @@
> [...]
> +      '';
> +    };
> +    critical = mkOption {
> +      type = types.ints.unsigned;
> +      description = ''
> +        The critical watermark level. Alert sent to log, followed by reboot or script action.
> +      '';
> +    };

I skipped this because of the loadavg stuff - it's based on the core count as far as I can tell.
But I added defaults for the two others with the extra two arguments.
