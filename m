From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feishu: do not use native Wayland even when NIXOS_OZONE_WL is set
Date: Mon, 17 Jun 2024 17:12:35 +0000
Message-ID: <318039.rc1643148489@nixpkgs.nixlore.dev>
In-Reply-To: <318039.patch.1fb71839a2fe@nixpkgs.nixlore.dev>
References: <318039@nixpkgs.nixlore.dev> <318039.patch.1fb71839a2fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318039#discussion_r1643148489
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/feishu/default.nix b/pkgs/applications/networking/instant-messengers/feishu/default.nix
> @@ -179,7 +183,7 @@ stdenv.mkDerivation {
>        wrapProgram $executable \
>          --prefix XDG_DATA_DIRS    :  "$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH" \
>          --prefix LD_LIBRARY_PATH  :  ${rpath}:$out/opt/bytedance/feishu:${addOpenGLRunpath.driverLink}/share \
> -        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
> +        ${nativeWaylandSupport}

Missing `\`.

We'd better just remove it and leave a comment
