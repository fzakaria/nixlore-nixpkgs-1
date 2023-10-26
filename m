From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Rebuildable system & appliance
Date: Thu, 26 Oct 2023 12:08:42 +0000
Message-ID: <263462.rc1373053151@nixpkgs.nixlore.dev>
In-Reply-To: <263462.rc1372855901@nixpkgs.nixlore.dev>
References: <263462@nixpkgs.nixlore.dev> <263462.rc1372855901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263462#discussion_r1373053151
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/activatable-system.nix b/nixos/modules/system/activation/activatable-system.nix
> @@ -22,28 +22,30 @@ let
> [...]
> -      --subst-var-by localeArchive "${config.i18n.glibcLocales}/lib/locale/locale-archive" \
> -      --subst-var-by perl "${perlWrapped}" \
> -      --subst-var-by shell "${pkgs.bash}/bin/sh" \
> -      --subst-var-by su "${pkgs.shadow.su}/bin/su" \
> -      --subst-var-by systemd "${config.systemd.package}" \
> -      --subst-var-by utillinux "${pkgs.util-linux}" \
> -      ;
> +    ${lib.optionalString config.system.rebuildable ''

Sadly that breaks the separateActivationScript. So we have to introduce a new variable or keep the changes in activatable-system. I called the new variable `system.activatableSystemBuilderCommands` in the last changes I pushed but I'm not very happy with the name.
