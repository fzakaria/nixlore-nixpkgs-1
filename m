From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: add new implementation
Date: Thu, 09 May 2024 21:31:32 +0000
Message-ID: <308801.rc1596008427@nixpkgs.nixlore.dev>
In-Reply-To: <308801.rc1594208090@nixpkgs.nixlore.dev>
References: <308801@nixpkgs.nixlore.dev> <308801.rc1594208090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308801#discussion_r1596008427
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switchable-system.nix b/nixos/modules/system/activation/switchable-system.nix
> @@ -4,52 +4,95 @@ let
> [...]
> +          wrapProgram $out/bin/switch-to-configuration \
> +            --set OUT $out \
> +            --set TOPLEVEL ''${!toplevelVar} \
> +            --set DISTRO_ID ${lib.escapeShellArg config.system.nixos.distroId} \
> +            --set INSTALL_BOOTLOADER ${lib.escapeShellArg config.system.build.installBootLoader} \
> +            --set LOCALE_ARCHIVE ${config.i18n.glibcLocales}/lib/locale/locale-archive \
> +            --set SYSTEMD ${config.systemd.package} \
> +            --set UTILLINUX ${pkgs.util-linux} \

Implemented to not need util-linux at all anymore, thanks!
