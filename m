From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/phpfpm: Change phpOptions to structural options
Date: Tue, 29 Sep 2026 14:05:27 +0000
Message-ID: <318740.rc4134398298@nixpkgs.nixlore.dev>
In-Reply-To: <318740.patch.86c99622fd7b@nixpkgs.nixlore.dev>
References: <318740@nixpkgs.nixlore.dev> <318740.patch.86c99622fd7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318740#discussion_r4134398298
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/zabbix.nix b/nixos/modules/services/web-apps/zabbix.nix
> @@ -280,25 +281,25 @@ in
> [...]
> +        "session.save_path" = "${stateDir}/session";
> +      }
> +      // optionalAttrs (config.time.timeZone != null) {
> +        "date.timezone" = config.time.timeZone;
> +      }
> +      // optionalAttrs (cfg.database.type == "oracle") {
> +        extension = "${pkgs.phpPackages.oci8}/lib/php/extensions/oci8.so";
> +      };

Should we not use lib.mkIf here?
