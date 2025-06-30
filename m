From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linkding: init at 1.36.0
Date: Mon, 30 Jun 2025 17:51:37 +0000
Message-ID: <404962.rc2175603535@nixpkgs.nixlore.dev>
In-Reply-To: <404962.patch.17a145512896@nixpkgs.nixlore.dev>
References: <404962@nixpkgs.nixlore.dev> <404962.patch.17a145512896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404962#discussion_r2175603535
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/linkding.nix b/nixos/modules/services/web-apps/linkding.nix
> @@ -0,0 +1,266 @@
> [...]
> +    enableRequestLogs = lib.mkOption {
> +      default = true;
> +      description = ''
> +        Set uWSGI [disable-logging](https://uwsgi-docs.readthedocs.io/en/latest/Options.html#disable-logging) parameter
> +        (`LD_DISABLE_REQUEST_LOGS` environment variable)[https://linkding.link/options/#ld_disable_request_logs].
> +      '';
> +      type = lib.types.bool;
> +    };

This would be better suited as a [freeform module](https://nixos.org/manual/nixos/stable/#sec-freeform-modules). This way, not every possible env variable needs to be declared as an option, and kept up to date in the future. If needed, some options can still be explicitly declared, see [this example](https://nixos.org/manual/nixos/stable/#ex-settings-typed-attrs).

The module for [paperless](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/paperless.nix) does it this way, you can probably copy a lot or take inspiration from there.
