From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/recyclarr: init module
Date: Thu, 30 Jan 2025 22:36:26 +0000
Message-ID: <374070.rc1936383262@nixpkgs.nixlore.dev>
In-Reply-To: <374070.patch.77163c220560@nixpkgs.nixlore.dev>
References: <374070@nixpkgs.nixlore.dev> <374070.patch.77163c220560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374070#discussion_r1936383262
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/recyclarr.nix b/nixos/modules/services/misc/recyclarr.nix
> @@ -0,0 +1,166 @@
> [...]
> +        The configuration is processed using [utils.genJqSecretsReplacementSnippet](https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/utils.nix#L232-L331) to handle secret substitution.
> +
> +        To avoid permission issues, secrets should be provided via systemd's credential mechanism:
> +
> +        ```nix
> +        systemd.services.recyclarr.serviceConfig.LoadCredential = [
> +          "radarr-api_key:''${config.sops.secrets.radarr-api_key.path}"
> +        ];

Oh that's a pretty nice way to handle this.

I recall @Stunkymonkey mentioned wanting to work towards a reusable and automated way to do this (`LoadCredential`) for any module needing secrets.

@Stunkymonkey this seems relevant to your interests, if you also want to review it.
