From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd-confinement: support ProtectSystem=/DynamicUser=
Date: Wed, 28 Feb 2024 08:00:37 +0000
Message-ID: <289593.rc1505510277@nixpkgs.nixlore.dev>
In-Reply-To: <289593.patch.e4bd1e8f9237@nixpkgs.nixlore.dev>
References: <289593@nixpkgs.nixlore.dev> <289593.patch.e4bd1e8f9237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289593#discussion_r1505510277
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/systemd-confinement.nix b/nixos/modules/security/systemd-confinement.nix
> @@ -183,6 +182,14 @@ in {
>          echo "BindReadOnlyPaths=$realprog:/bin/sh" >> "$serviceFile"
>        ''}
>  
> +      # If DynamicUser= is enabled, PrivateTmp= is implied (and cannot be turned off).
> +      # but with "chroot-only" the tmp directories are not expected,
> +      # So disable them unless PrivateTmp=true is explicitely set **in the NixOS configuration**.
> +      ${lib.optionalString (cfg.confinement.mode == "chroot-only" && !cfg.serviceConfig.PrivateTmp) ''

This also should not depend on `chroot-only`, even though it wouldn't increase the attack surface on `full-apivfs`.
