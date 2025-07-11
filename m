From: "naminx" <naminx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] ExpressVPN 3.52.0.2 -> 5.0.1.11498
Date: Fri, 11 Jul 2025 11:57:06 +0000
Message-ID: <392292.rc2200529459@nixpkgs.nixlore.dev>
In-Reply-To: <392292.rc2191802197@nixpkgs.nixlore.dev>
References: <392292@nixpkgs.nixlore.dev> <392292.rc2191802197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392292#discussion_r2200529459
X-GitHub-Login: naminx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/expressvpn/package.nix b/pkgs/by-name/ex/expressvpn/package.nix
> @@ -1,115 +1,178 @@
> [...]
> -      runHook postInstall
> +      mkdir -p $out/libexec/expressvpn
> +      cp -r ${archDir}/expressvpnfiles/* $out/libexec/expressvpn/
> +      find $out/libexec/expressvpn/lib -name '*.so*' -exec chmod -x '{}' +
> +      mkdir -p $out/share/icons/hicolor/256x256/apps
> +      cp ${archDir}/installfiles/app-icon.png $out/share/icons/hicolor/256x256/apps/expressvpn.png
> +      mkdir -p $out/share/applications
> +      cp ${archDir}/installfiles/expressvpn.desktop $out/share/applications/

> Why remove executable permissions on those `.so`?

Most of my *.so just don't have the exec permissions set. Moreover, I'm not sure but I don't think they are intended to be called directly. However, I understand that removing exec permissions is not required.

Thanks for the tip on using install instead of mkdir & cp combination. I'll fix it according to your suggestion.

EDIT: I have to revert the first install to mkdir & cp -r, because expressvpnfiles/* are directories.
