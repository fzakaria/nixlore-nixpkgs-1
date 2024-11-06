From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulip: build package from source
Date: Wed, 06 Nov 2024 20:00:01 +0000
Message-ID: <279545.rc1831637309@nixpkgs.nixlore.dev>
In-Reply-To: <279545.r2419306156@nixpkgs.nixlore.dev>
References: <279545@nixpkgs.nixlore.dev> <279545.r2419306156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279545#discussion_r1831637309
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/zulip/default.nix b/pkgs/applications/networking/instant-messengers/zulip/default.nix
> @@ -1,35 +1,70 @@
> [...]
>  
> -  extraInstallCommands = ''
> -    install -m 444 -D ${appimageContents}/zulip.desktop $out/share/applications/zulip.desktop
> -    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/512x512/apps/zulip.png \
> -      $out/share/icons/hicolor/512x512/apps/zulip.png
> -    substituteInPlace $out/share/applications/zulip.desktop \
> -      --replace-fail 'Exec=AppRun' 'Exec=${pname}'
> +    makeWrapper '${electron_32}/bin/electron' "$out/bin/zulip" \

This should be `makeShellWrapper`, in case `makeBinaryWrapper` ever becomes the default, since the `${…:+…}` construction is shell-specific.

And `makeShellWrapper` should be added to `nativeBuildInputs` if we’re using it directly, even though it’s indirectly pulled in via `buildNpmPackage`.
