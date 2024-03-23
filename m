From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docuum: init at 0.23.1
Date: Sat, 23 Mar 2024 17:24:42 +0000
Message-ID: <296729.rc1536665319@nixpkgs.nixlore.dev>
In-Reply-To: <296729.patch.94d6d4e93a3c@nixpkgs.nixlore.dev>
References: <296729@nixpkgs.nixlore.dev> <296729.patch.94d6d4e93a3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296729#discussion_r1536665319
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/docuum.nix b/nixos/modules/services/admin/docuum.nix
> @@ -0,0 +1,45 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      path = [ config.virtualisation.docker.package ];
> +      script = ''
> +        HOME=$STATE_DIRECTORY ${utils.escapeSystemdExecArgs [
> +          (getExe pkgs.docuum)
> +          "--threshold" cfg.threshold
> +        ]}
> +      '';

Use `environment.HOME = "/var/lib/docuum"` instead. Then we don't need to render a bash script for the start command.
