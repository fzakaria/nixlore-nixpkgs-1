From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/syncthing: Add apiKeyFile option (#401745)
Date: Thu, 03 Dec 2026 13:43:18 +0000
Message-ID: <401900.rc4785566527@nixpkgs.nixlore.dev>
In-Reply-To: <401900.patch.32dc2cc9c068@nixpkgs.nixlore.dev>
References: <401900@nixpkgs.nixlore.dev> <401900.patch.32dc2cc9c068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401900#discussion_r4785566527
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -342,6 +342,16 @@ let
> [...]
> +        # apiKey is part of gui section. We need to merge it because
> +        # otherwise the other gui options would get cleared.
> +        initial_guiConfig=$(echo ${
> +          lib.escapeShellArg (builtins.toJSON (if cleanedConfig ? gui then cleanedConfig.gui else { }))
> +        })
> +        echo $initial_guiConfig \
> +          | ${jq} --rawfile apiKey ${lib.escapeShellArg cfg.apiKeyFile} '.apiKey = ($apiKey | trim)' \
> +          | curl --json @- -X PUT ${curlAddressArgs "/rest/config/gui"}

What about using `-X PATCH`? Maybe that would enable you to not retrieve the `initial_guiConfig` yourself, and only add add the `apiKey` yourself.
