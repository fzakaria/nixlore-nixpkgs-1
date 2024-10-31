From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6.qtModule: support finalAttrs
Date: Thu, 31 Oct 2024 04:14:55 +0000
Message-ID: <352466.rc1823752665@nixpkgs.nixlore.dev>
In-Reply-To: <352466.patch.58712c3f0d57@nixpkgs.nixlore.dev>
References: <352466@nixpkgs.nixlore.dev> <352466.patch.58712c3f0d57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352466#discussion_r1823752665
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtwayland.nix b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
> @@ -22,4 +23,11 @@ qtModule {
>    postPatch = ''
>      cp ${wayland-scanner}/share/wayland/wayland.xml src/3rdparty/protocol/wayland/wayland.xml
>    '';
> -}
> +
> +  passthru = {
> +    plugins = runCommand "${finalAttrs.finalPackage.name}-only-plugins" { } ''

Could be abstracted away in to qtModule and added with a `hasQtPlugins = true`
