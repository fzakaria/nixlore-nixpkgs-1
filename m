From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] watchdogd: init at 4.0; add module
Date: Wed, 03 Jan 2024 22:03:59 +0000
Message-ID: <264552.rc1441006265@nixpkgs.nixlore.dev>
In-Reply-To: <264552.patch.58cbe00eb63f@nixpkgs.nixlore.dev>
References: <264552@nixpkgs.nixlore.dev> <264552.patch.58cbe00eb63f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264552#discussion_r1441006265
X-GitHub-Login: h7x4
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

While this might mess up the args of this nice `mkOption` function a bit, I think it would be a lot better user experience for this module if we set some defaults for this. As it stands now, the user would have to set all 6 watermark levels manually, unless I'm reading it wrong. Since the function is never exposed to the user, maybe you could just add two more arguments?

These seem to be the upstream defaults: https://github.com/troglobit/watchdogd/blob/6ae714cd22f24e79270296774e2bfb36570d8209/watchdogd.conf#L92-L165
