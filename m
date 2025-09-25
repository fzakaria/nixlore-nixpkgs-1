From: "universenox" <universenox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/syncthing: Add apiKeyFile option (#401745)
Date: Thu, 25 Sep 2025 22:29:43 +0000
Message-ID: <401900.rc2380453779@nixpkgs.nixlore.dev>
In-Reply-To: <401900.patch.32dc2cc9c068@nixpkgs.nixlore.dev>
References: <401900@nixpkgs.nixlore.dev> <401900.patch.32dc2cc9c068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401900#discussion_r2380453779
X-GitHub-Login: universenox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -251,6 +251,25 @@ let
> [...]
> +        lib.optionalString (cfg.apiKeyFile != null) ''
> +          # apiKey is part of gui section. We need to merge it because
> +          # otherwise the other gui options would get cleared.
> +          new_apiKey=$(cat ${lib.escapeShellArg cfg.apiKeyFile})
> +          initial_guiConfig=$(echo ${
> +            lib.escapeShellArg (builtins.toJSON (if cleanedConfig ? gui then cleanedConfig.gui else { }))
> +          })
> +          updated_guiConfig=$(echo $initial_guiConfig | ${jq} ".apiKey = \"$new_apiKey\"")

The argument to jq would temporarily show in process listings, potentially leaking the secret to other users on the machine.
