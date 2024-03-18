From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/garage: add env-var wrapper for admin cli
Date: Mon, 18 Mar 2024 21:41:34 +0000
Message-ID: <294542.rc1529321099@nixpkgs.nixlore.dev>
In-Reply-To: <294542.rc1529243603@nixpkgs.nixlore.dev>
References: <294542@nixpkgs.nixlore.dev> <294542.rc1529243603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294542#discussion_r1529321099
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/garage.nix b/nixos/modules/services/web-servers/garage.nix
> @@ -6,6 +6,16 @@ let
> [...]
>    toml = pkgs.formats.toml { };
>    configFile = toml.generate "garage.toml" cfg.settings;
> +  wrapper = pkgs.writeScriptBin "garage" ''
> +    # make it so all future variables set are automatically exported as environment variables
> +    set -a
> +
> +    # source the set environmentFile (since systemd EnvironmentFile is supposed to be a minor subset of posix sh parsing) (with shell arg escaping to avoid quoting issues)
> +    . ${lib.escapeShellArg cfg.environmentFile}

I just moved the wrapper inline again since we don't have branching.
