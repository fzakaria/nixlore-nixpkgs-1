From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost-desktop: support NIXOS_OZONE_WL and fix sso login redirects
Date: Wed, 03 Apr 2024 20:35:41 +0000
Message-ID: <301283.rc1550425904@nixpkgs.nixlore.dev>
In-Reply-To: <301283.patch.4b894df40070@nixpkgs.nixlore.dev>
References: <301283@nixpkgs.nixlore.dev> <301283.patch.4b894df40070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301283#discussion_r1550425904
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/mattermost-desktop/default.nix b/pkgs/applications/networking/instant-messengers/mattermost-desktop/default.nix
> @@ -53,7 +53,9 @@ stdenv.mkDerivation {
>        --replace /share/mattermost-desktop/mattermost-desktop /bin/mattermost-desktop
>  
>      makeWrapper '${lib.getExe electron_28}' $out/bin/${pname} \
> -      --add-flags $out/share/${pname}/app.asar
> +      --set-default ELECTRON_IS_DEV 0 \
> +      --add-flags $out/share/${pname}/app.asar \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"

can we construct the string for `NIXOS_OZONE_WL` in a let binding so it's easier to read, all the escaping is quite a bit of obfuscation.
