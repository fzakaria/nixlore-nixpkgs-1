From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linkding: init at 1.36.0
Date: Sat, 05 Jul 2025 16:24:34 +0000
Message-ID: <404962.rc2187430994@nixpkgs.nixlore.dev>
In-Reply-To: <404962.patch.17a145512896@nixpkgs.nixlore.dev>
References: <404962@nixpkgs.nixlore.dev> <404962.patch.17a145512896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404962#discussion_r2187430994
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/linkding.nix b/nixos/modules/services/web-apps/linkding.nix
> @@ -0,0 +1,266 @@
> [...]
> +        // lib.optionalAttrs (config.services.linkding.databasePort != null) {
> +          LD_DB_PORT = config.services.linkding.databasePort;
> +        }
> +        // lib.optionalAttrs (config.services.linkding.singleFileOptions != null) {
> +          LD_SINGLEFILE_OPTIONS = config.services.linkding.singleFileOptions;
> +        };
> +
> +      serviceConfig.ExecStart = "${config.services.linkding.package}/bootstrap.sh";

I don't think this script is the right one to run - it's not aware of the python application that was built, and it tries to write to `/etc/linkding/data`. The unit should probably set a StateDirectory and use that instead?
