From: "lordkekz" <lordkekz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/syncthing: Add apiKeyFile option (#401745)
Date: Fri, 26 Sep 2025 14:33:21 +0000
Message-ID: <401900.rc2382613569@nixpkgs.nixlore.dev>
In-Reply-To: <401900.rc2380453779@nixpkgs.nixlore.dev>
References: <401900@nixpkgs.nixlore.dev> <401900.rc2380453779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401900#discussion_r2382613569
X-GitHub-Login: lordkekz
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

Good catch! It looks like jq [can read raw files](https://github.com/jqlang/jq/discussions/2908#discussioncomment-7094573), so I'll try to let it read the key file directly.
