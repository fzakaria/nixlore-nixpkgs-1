From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/garage: add env-var wrapper for admin cli
Date: Mon, 18 Mar 2024 21:18:04 +0000
Message-ID: <294542.rc1529291845@nixpkgs.nixlore.dev>
In-Reply-To: <294542.rc1529244793@nixpkgs.nixlore.dev>
References: <294542@nixpkgs.nixlore.dev> <294542.rc1529244793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294542#discussion_r1529291845
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/garage.nix b/nixos/modules/services/web-servers/garage.nix
> @@ -6,6 +6,16 @@ let
> [...]
> +    # make it so all future variables set are automatically exported as environment variables
> +    set -a
> +
> +    # source the set environmentFile (since systemd EnvironmentFile is supposed to be a minor subset of posix sh parsing) (with shell arg escaping to avoid quoting issues)
> +    . ${lib.escapeShellArg cfg.environmentFile}
> +
> +    # exec the program with quoted args (also with shell arg escaping for the program path to avoid quoting issues there)
> +    exec ${lib.escapeShellArg (lib.getExe cfg.package)} "$@"

If the `meta.mainProgram` has spaces or other sussy characters in it, it needs escaping
