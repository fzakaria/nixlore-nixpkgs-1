From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feishu: do not use native Wayland even when NIXOS_OZONE_WL is set
Date: Mon, 17 Jun 2024 18:00:24 +0000
Message-ID: <318039.rc1643201720@nixpkgs.nixlore.dev>
In-Reply-To: <318039.rc1643148489@nixpkgs.nixlore.dev>
References: <318039@nixpkgs.nixlore.dev> <318039.rc1643148489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318039#discussion_r1643201720
X-GitHub-Login: eclairevoyant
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

Yeah, I agree with Aleksanaa - this breaks the following line due to the use of `optionalString` + newline. The comment should not go in the middle of the `wrapProgram` command either, somewhere before is fine.
