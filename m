From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/phpfpm: Change phpOptions to structural options
Date: Mon, 10 Jun 2024 17:13:28 +0000
Message-ID: <318740.rc1633581423@nixpkgs.nixlore.dev>
In-Reply-To: <318740.patch.86c99622fd7b@nixpkgs.nixlore.dev>
References: <318740@nixpkgs.nixlore.dev> <318740.patch.86c99622fd7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318740#discussion_r1633581423
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/zabbix.nix b/nixos/modules/services/web-apps/zabbix.nix
> @@ -174,23 +174,23 @@ in
> [...]
> -      '' + optionalString (config.time.timeZone != null) ''
> -        date.timezone = "${config.time.timeZone}"
> -      '' + optionalString (cfg.database.type == "oracle") ''
> -        extension=${pkgs.phpPackages.oci8}/lib/php/extensions/oci8.so
> -      '';
> +        session.save_path = "${stateDir}/session";
> +      } // optionalAttrs (config.time.timeZone != null) {
> +        date.timezone = config.time.timeZone;

```suggestion
        "session.save_path" = "${stateDir}/session";
      } // optionalAttrs (config.time.timeZone != null) {
        "date.timezone" = config.time.timeZone;
```
