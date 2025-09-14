From: "shokerplz" <shokerplz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cloudflare-ddns: init at 1.15.1
Date: Sun, 14 Sep 2025 23:10:07 +0000
Message-ID: <394668.rc2347632415@nixpkgs.nixlore.dev>
In-Reply-To: <394668.rc2342562191@nixpkgs.nixlore.dev>
References: <394668@nixpkgs.nixlore.dev> <394668.rc2342562191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394668#discussion_r2347632415
X-GitHub-Login: shokerplz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cloudflare-ddns.nix b/nixos/modules/services/networking/cloudflare-ddns.nix
> @@ -0,0 +1,327 @@
> [...]
> +            (toEnv "UPDATE_TIMEOUT" cfg.updateTimeout)
> +
> +            (toEnvMaybe (cfg.healthchecks != null) "HEALTHCHECKS" cfg.healthchecks)
> +            (toEnvMaybe (cfg.uptimeKuma != null) "UPTIMEKUMA" cfg.uptimeKuma)
> +            (toEnvMaybeList (cfg.shoutrrr != null) "SHOUTRRR" (lib.concatStringsSep "\n" cfg.shoutrrr))
> +          ];
> +
> +        ExecStart = "${lib.getExe config.package}";

done
