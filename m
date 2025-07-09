From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add option enabledApps
Date: Wed, 09 Jul 2025 12:38:50 +0000
Message-ID: <413422.rc2194922986@nixpkgs.nixlore.dev>
In-Reply-To: <413422.patch.29dbbe36adcb@nixpkgs.nixlore.dev>
References: <413422@nixpkgs.nixlore.dev> <413422.patch.29dbbe36adcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413422#discussion_r2194922986
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -1245,9 +1255,49 @@ in
> [...]
> +                MANDATORY_APPS=$(${lib.getExe pkgs.jq} -r '.alwaysEnabled | join(" ")' "${cfg.package}/core/shipped.json")
> +
> +                # List of apps that should be enabled
> +                SHOULD_BE_ENABLED="$MANDATORY_APPS ${
> +                  concatStringsSep " " (
> +                    lib.unique (
> +                      cfg.enabledApps
> +                      ++ lib.optionals (cfg.extraAppsEnable && cfg.extraApps != { }) (attrNames cfg.extraApps)

```suggestion
                      ++ lib.optionals (cfg.extraAppsEnable) (attrNames cfg.extraApps)
```
This shouldn't be necessary, right? If it is empty it will produce an empty string anyway.
