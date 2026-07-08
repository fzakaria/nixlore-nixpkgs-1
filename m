From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/syncthing: Add apiKeyFile option (#401745)
Date: Wed, 08 Jul 2026 10:33:35 +0000
Message-ID: <401900.rc3543199386@nixpkgs.nixlore.dev>
In-Reply-To: <401900.rc3543057332@nixpkgs.nixlore.dev>
References: <401900@nixpkgs.nixlore.dev> <401900.rc3543057332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401900#discussion_r3543199386
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -334,6 +334,25 @@ let
> [...]
> +          # otherwise the other gui options would get cleared.
> +          initial_guiConfig=$(echo ${
> +            lib.escapeShellArg (builtins.toJSON (if cleanedConfig ? gui then cleanedConfig.gui else { }))
> +          })
> +          echo $initial_guiConfig \
> +            | ${jq} --rawfile data ${lib.escapeShellArg cfg.apiKeyFile} '.apiKey = ($data | trim)' \
> +            | curl --json @- -X PUT ${curlAddressArgs "/rest/config/gui"}
> +        ''

From [here](https://docs.syncthing.net/rest/config.html#rest-config-options-rest-config-ldap-rest-config-gui):

> `GET` returns the respective object, `PUT` replaces the entire object and `PATCH` replaces only the given child objects.
