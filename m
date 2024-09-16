From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: support Muse Sounds
Date: Mon, 16 Sep 2024 12:53:32 +0000
Message-ID: <342291.rc1761092744@nixpkgs.nixlore.dev>
In-Reply-To: <342291.rc1761086525@nixpkgs.nixlore.dev>
References: <342291@nixpkgs.nixlore.dev> <342291.rc1761086525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342291#discussion_r1761092744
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

> It feels a bit odd to do that. If I understand correctly, using `makeQtWrapper` with `--argv mscore` should be equivalent?

Oh wait never mind, I understand now - we can't wrap `.mscore-wrapped`, that's the main point.
