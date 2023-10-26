From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Rebuildable system & appliance
Date: Thu, 26 Oct 2023 11:43:10 +0000
Message-ID: <263462.rc1373022759@nixpkgs.nixlore.dev>
In-Reply-To: <263462.rc1372855901@nixpkgs.nixlore.dev>
References: <263462@nixpkgs.nixlore.dev> <263462.rc1372855901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263462#discussion_r1373022759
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

We would need a new variable (e.g. `system.build.systemBuilderCommands`) to communicate between the new file and the currently local `systemBuilderCommands` in activatable-system though. Is this desirable?
