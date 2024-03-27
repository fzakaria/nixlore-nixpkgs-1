From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/buildbot: add environmentFiles option
Date: Wed, 27 Mar 2024 09:26:23 +0000
Message-ID: <298693.rc1540739042@nixpkgs.nixlore.dev>
In-Reply-To: <298693.rc1539700823@nixpkgs.nixlore.dev>
References: <298693@nixpkgs.nixlore.dev> <298693.rc1539700823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298693#discussion_r1540739042
X-GitHub-Login: Mic92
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

I fixed the filemode stuff in buildbot and it's part of nixpkgs unstable.
It was too hard to backport the buildbot release as a whole, but you can get the patch from here:

https://github.com/Mic92/buildbot-nix/blob/main/nix/0001-allow-secrets-to-be-group-readable.patch
