From: "aou" <aou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/buildbot: add environmentFiles option
Date: Tue, 26 Mar 2024 16:53:04 +0000
Message-ID: <298693.rc1539730047@nixpkgs.nixlore.dev>
In-Reply-To: <298693.rc1539700823@nixpkgs.nixlore.dev>
References: <298693@nixpkgs.nixlore.dev> <298693.rc1539700823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298693#discussion_r1539730047
X-GitHub-Login: aou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildbot/master.nix b/nixos/modules/services/continuous-integration/buildbot/master.nix
> @@ -247,6 +247,18 @@ in {
> [...]
> +      environmentFiles = mkOption {
> +        type = types.listOf types.path;
> +        default = [];
> +        example = [ "/run/secrets/buildbot-master" ];
> +        description = lib.mdDoc ''
> +          File to load as environment file. Environment variables from this file
> +          will be interpolated into the config file using envsubst with this
> +          syntax: `$ENVIRONMENT` or `''${VARIABLE}`.

ahh thank you! I thought of using buildbot's secrets but did not know you could use it in things other than steps and services. But your solution is much better. Also I should've looked in buildbot-nix.
