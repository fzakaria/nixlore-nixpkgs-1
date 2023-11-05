From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] athens: init at 0.12.1
Date: Sun, 05 Nov 2023 20:52:53 +0000
Message-ID: <265349.rc1382645023@nixpkgs.nixlore.dev>
In-Reply-To: <265349.patch.9c5825bd27f5@nixpkgs.nixlore.dev>
References: <265349@nixpkgs.nixlore.dev> <265349.patch.9c5825bd27f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265349#discussion_r1382645023
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/athens.nix b/nixos/modules/services/development/athens.nix
> @@ -0,0 +1,918 @@
> [...]
> +
> +    logLevel = mkOption {
> +      type = types.nullOr (types.enum [ "panic" "fatal" "error" "warning" "info" "debug" "trace" ]);
> +      description = lib.mdDoc ''
> +        Log level for Athens.
> +        Supports all logrus log levels (https://github.com/Sirupsen/logrus#level-logging)".
> +      '';
> +      default = "info";

Defaulting to info seems to print quite a lot. Might be a good idea to increase the default to `warning`.
