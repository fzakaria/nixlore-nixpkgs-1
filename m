From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: a huge refactor
Date: Thu, 25 Apr 2024 19:47:47 +0000
Message-ID: <299600.rc1580044412@nixpkgs.nixlore.dev>
In-Reply-To: <299600.patch.125be154a176@nixpkgs.nixlore.dev>
References: <299600@nixpkgs.nixlore.dev> <299600.patch.125be154a176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299600#discussion_r1580044412
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vl/vlc/package.nix b/pkgs/by-name/vl/vlc/package.nix
> @@ -284,11 +287,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    ${if stdenv.buildPlatform.canExecute stdenv.hostPlatform
> +      then "$out"
> +      else pkgsBuildBuild.libvlc}/lib/vlc/vlc-cache-gen $out/vlc/plugins
>    '' + optionalString withQt5 ''
>      remove-references-to -t "${libsForQt5.qtbase.dev}" $out/lib/vlc/plugins/gui/libqt_plugin.so
>    '';
>  
> +  passthru = {

We cannot use https://github.com/NixOS/nixpkgs/blob/5e05a5e3c91689cee2fe56ab7463a40b42d78990/doc/build-helpers/testers.chapter.md#check-the-program-version-using-a-specified-command-and-expected-version-string here?
