From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6.qtModule: support finalAttrs
Date: Thu, 31 Oct 2024 19:49:16 +0000
Message-ID: <352466.rc1825087661@nixpkgs.nixlore.dev>
In-Reply-To: <352466.rc1823758871@nixpkgs.nixlore.dev>
References: <352466@nixpkgs.nixlore.dev> <352466.rc1823758871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352466#discussion_r1825087661
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
> @@ -257,6 +258,13 @@ stdenv.mkDerivation rec {
>  
>    dontWrapQtApps = true;
>  
> +  passthru = {
> +    plugins = runCommand "${finalAttrs.finalPackage.name}-only-plugins" { } ''
> +      mkdir -p "$out/lib/qt-6/plugins"
> +      ln -s "${finalAttrs.finalPackage}/lib/qt-6/plugins" "$out/lib/qt-6/plugins"

> Maybe we can just fix splitting $dev properly, and then have the hooks only propagate $out?

Libs will still be in $out so there will still be some pollution
The wrapGApps hook should really do this kind of separation with it's propagations too but it's too late for that.
