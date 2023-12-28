From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/jellyfin: add directory options
Date: Thu, 28 Dec 2023 02:42:22 +0000
Message-ID: <277220.rc1437340131@nixpkgs.nixlore.dev>
In-Reply-To: <277220.rc1437339167@nixpkgs.nixlore.dev>
References: <277220@nixpkgs.nixlore.dev> <277220.rc1437339167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277220#discussion_r1437340131
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
> @@ -24,6 +24,40 @@ in
> [...]
> +          base data directory, see https://jellyfin.org/docs/general/administration/configuration/#data-directory
> +        '';
> +      };
> +
> +      configDir = mkOption {
> +        type = types.path;
> +        default = "${cfg.dataDir}/config";
> +        defaultText = "\${cfg.dataDir}/config";

`''$` is an escape when the string is `'' ''`. For double quoted strings, `\$` is appropriate
