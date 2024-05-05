From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Sun, 05 May 2024 18:09:06 +0000
Message-ID: <274052.rc1590377338@nixpkgs.nixlore.dev>
In-Reply-To: <274052@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1590377338
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,278 @@
> [...]
> +              URI to the pantalaimon instance, if configured. Else unset.
> +            '';
> +            description = ''
> +              Base URL of the Matrix homeserver, that provides the Client-Server API.
> +              If `services.draupnir.pantalaimon.enable` is `true`, this option will become read only. Configure `services.draupnir.pantalaimon.options.homeserver` instead in that case.
> +              The listen address of `pantalaimon` will then become the `homeserverUrl` of `draupnir`.
> +            '';
> +          } // lib.optionalAttrs cfg.pantalaimon.enable {

This is incorrect and is causing your ci failures. You want to change it to directly set it (probably *without* mkDefault, since the docs here suggest it shouldn't be set by the user in such a case) in config =, instead of putting it in here.

Should be something like: 
`homeserverUrl = lib.mkIf cfg.pantalaimon.enable (the default here)`
