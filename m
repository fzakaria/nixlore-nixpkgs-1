From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/garage: add env-var wrapper for admin cli
Date: Mon, 18 Mar 2024 20:37:44 +0000
Message-ID: <294542.rc1529243603@nixpkgs.nixlore.dev>
In-Reply-To: <294542.patch.9ec0e31f79d6@nixpkgs.nixlore.dev>
References: <294542@nixpkgs.nixlore.dev> <294542.patch.9ec0e31f79d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294542#discussion_r1529243603
X-GitHub-Login: RaitoBezarius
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

nit: I'd move the comments in the Nix code rather than in the shell script, they serve developers reading the code and trying to understand the intents.
