From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/exportarr: init
Date: Mon, 06 Nov 2023 17:36:13 +0000
Message-ID: <265696.rc1383716240@nixpkgs.nixlore.dev>
In-Reply-To: <265696.rc1382656925@nixpkgs.nixlore.dev>
References: <265696@nixpkgs.nixlore.dev> <265696.rc1382656925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265696#discussion_r1383716240
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/exportarr.nix b/nixos/modules/services/monitoring/prometheus/exporters/exportarr.nix
> @@ -0,0 +1,52 @@
> [...]
> +      };
> +    };
> +  };
> +  serviceOpts = {
> +    serviceConfig = {
> +      LoadCredential = lib.optionalString (cfg.apiKeyFile != null) "api-key:${cfg.apiKeyFile}";
> +      ExecStart = ''${cfg.package}/bin/exportarr ${type} "$@"'';
> +    };

thanks. did not think about this yet, was just focusing on functionality.

applied your changes.
