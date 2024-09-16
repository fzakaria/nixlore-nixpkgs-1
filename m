From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: support Muse Sounds
Date: Mon, 16 Sep 2024 13:12:28 +0000
Message-ID: <342291.rc1761122286@nixpkgs.nixlore.dev>
In-Reply-To: <342291.rc1761086525@nixpkgs.nixlore.dev>
References: <342291@nixpkgs.nixlore.dev> <342291.rc1761086525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342291#discussion_r1761122286
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
> @@ -140,6 +140,26 @@ in stdenv'.mkDerivation (finalAttrs: {
> [...]
> +  #
> +  # wrapQtAppsHook uses wrapQtApp -> wrapProgram -> makeBinaryWrapper --inherit-argv0
> +  # so we disable it and explicitly use makeQtWrapper.
> +  dontWrapQtApps = stdenv.isLinux;
> +  postFixup = lib.optionalString stdenv.isLinux ''
> +    mv $out/bin/mscore $out
> +    makeQtWrapper $out/mscore $out/bin/mscore
> +  '';

> I can move it to libexec.

Wait maybe don't do that, due to this:

https://github.com/NixOS/nixpkgs/blob/31437c831582f3b7c54db408fbcbd3e9ae264648/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh#L79

Let's go for `$out/lib/mscore`
