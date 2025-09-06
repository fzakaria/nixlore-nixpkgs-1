From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cloudflare-ddns: init at 1.15.1
Date: Sat, 06 Sep 2025 09:35:35 +0000
Message-ID: <394668.rc2326713888@nixpkgs.nixlore.dev>
In-Reply-To: <394668.patch.9007662fd02c@nixpkgs.nixlore.dev>
References: <394668@nixpkgs.nixlore.dev> <394668.patch.9007662fd02c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394668#discussion_r2326713888
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cloudflare-ddns.nix b/nixos/modules/services/networking/cloudflare-ddns.nix
> @@ -0,0 +1,332 @@
> [...]
> +            (toEnv "UPDATE_TIMEOUT" cfg.updateTimeout)
> +
> +            (toEnvMaybe (cfg.healthchecks != null) "HEALTHCHECKS" cfg.healthchecks)
> +            (toEnvMaybe (cfg.uptimeKuma != null) "UPTIMEKUMA" cfg.uptimeKuma)
> +            (toEnvMaybeList (cfg.shoutrrr != null) "SHOUTRRR" (concatStringsSep "\n" cfg.shoutrrr))
> +          ];
> +
> +        ExecStart = "${cfg.package}/bin/ddns";

maybe use `${lib.getExe cfg.package}` here instead of hardcoding `/bin/ddns`
