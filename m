From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lemurs: init
Date: Mon, 05 May 2025 20:37:55 +0000
Message-ID: <329496.rc2074153185@nixpkgs.nixlore.dev>
In-Reply-To: <329496.patch.4779750bba10@nixpkgs.nixlore.dev>
References: <329496@nixpkgs.nixlore.dev> <329496.patch.4779750bba10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329496#discussion_r2074153185
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/lemurs.nix b/nixos/modules/services/display-managers/lemurs.nix
> @@ -0,0 +1,118 @@
> [...]
> +      };
> +      displayManager = {
> +        enable = true;
> +        execCmd = "exec ${lib.getExe cfg.package} --config ${settingsFormat.generate "config.toml" cfg.settings}";
> +        # set default settings
> +        lemurs.settings =
> +          let
> +            sessionData = config.services.displayManager.sessionData.desktops;

nit: the name for this variable is confusing.
```suggestion
            desktops = config.services.displayManager.sessionData.desktops;
```
