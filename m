From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: a huge refactor
Date: Fri, 21 Jun 2024 04:04:44 +0000
Message-ID: <299600.rc1648386431@nixpkgs.nixlore.dev>
In-Reply-To: <299600.rc1580044412@nixpkgs.nixlore.dev>
References: <299600@nixpkgs.nixlore.dev> <299600.rc1580044412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299600#discussion_r1648386431
X-GitHub-Login: AndersonTorres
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

Yes. I will refactor this.
