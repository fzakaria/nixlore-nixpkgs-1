From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/syncthing: Add apiKeyFile option (#401745)
Date: Thu, 03 Dec 2026 10:38:51 +0000
Message-ID: <401900.rc4783419460@nixpkgs.nixlore.dev>
In-Reply-To: <401900.patch.32dc2cc9c068@nixpkgs.nixlore.dev>
References: <401900@nixpkgs.nixlore.dev> <401900.patch.32dc2cc9c068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401900#discussion_r4783419460
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -352,11 +352,10 @@ let
> [...]
>            # apiKey is part of gui section. We need to merge it because
>            # otherwise the other gui options would get cleared.
> -          new_apiKey=$(cat ${lib.escapeShellArg cfg.apiKeyFile})
>            initial_guiConfig=$(echo ${
>              lib.escapeShellArg (builtins.toJSON (if cleanedConfig ? gui then cleanedConfig.gui else { }))
>            })
> -          updated_guiConfig=$(echo $initial_guiConfig | ${jq} ".apiKey = \"$new_apiKey\"")
> +          updated_guiConfig=$(echo $initial_guiConfig | ${jq} --rawfile data ${lib.escapeShellArg cfg.apiKeyFile} '.apiKey = $data')

Use `apiKey` name instead of the generic `data`.
