From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6.qtModule: support finalAttrs
Date: Thu, 31 Oct 2024 19:34:26 +0000
Message-ID: <352466.rc1825071941@nixpkgs.nixlore.dev>
In-Reply-To: <352466.rc1823758871@nixpkgs.nixlore.dev>
References: <352466@nixpkgs.nixlore.dev> <352466.rc1823758871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352466#discussion_r1825071941
X-GitHub-Login: NickCao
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

I don't like this either, could have been a separate output.
