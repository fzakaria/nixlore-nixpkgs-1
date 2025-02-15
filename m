From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victorialogs: init module
Date: Sat, 15 Feb 2025 06:20:16 +0000
Message-ID: <376834.rc1957051117@nixpkgs.nixlore.dev>
In-Reply-To: <376834.patch.a3827a595e3f@nixpkgs.nixlore.dev>
References: <376834@nixpkgs.nixlore.dev> <376834.patch.a3827a595e3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376834#discussion_r1957051117
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/victorialogs.nix b/nixos/modules/services/databases/victorialogs.nix
> @@ -0,0 +1,114 @@
> [...]
> +          "-loggerLevel=WARN"
> +        ]
> +      '';
> +      description = ''
> +        Extra options to pass to VictoriaLogs. See {command}`victoria-logs -help` for
> +        possible options.
> +      '';
> +    };

If you would like to go above and beyond: you could replace/compliment this with a `settings` option in the same format as `services.vmagent`. I very much prefer that API to typing out the full arguments

You can see how it's implemented [here](https://github.com/NixOS/nixpkgs/blob/866edf51b8f5b69a3ea648a489ff0c6a0bbd0bab/nixos/modules/services/monitoring/vmalert.nix#L13-L35)
