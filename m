From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: support Muse Sounds
Date: Mon, 16 Sep 2024 12:57:27 +0000
Message-ID: <342291.rc1761099128@nixpkgs.nixlore.dev>
In-Reply-To: <342291.rc1761085170@nixpkgs.nixlore.dev>
References: <342291@nixpkgs.nixlore.dev> <342291.rc1761085170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342291#discussion_r1761099128
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
> @@ -140,6 +140,26 @@ in stdenv'.mkDerivation (finalAttrs: {
> [...]
> +  #    the target of /self/proc/exe, which in Nixpkgs was "{...}/.mscore-wrapped"
> +  #
> +  # In order to achieve (2) we install the final binary as $out/mscore, and
> +  # in order to achieve (1) we use makeWrapper without --inherit-argv0.
> +  #
> +  # wrapQtAppsHook uses wrapQtApp -> wrapProgram -> makeBinaryWrapper --inherit-argv0
> +  # so we disable it and explicitly use makeQtWrapper.
> +  dontWrapQtApps = stdenv.isLinux;

After this PR:
1) On Linux, we disable the default `wrapQtAppsHook` and wrap the binary explicitly.
2) On macOS, nothing changes.

If I did this unconditionally:
```
  dontWrapQtApps = true;
  postFixup = ''
    mv $out/bin/mscore $out
    makeQtWrapper $out/mscore $out/bin/mscore
  '';
```
I might break MuseScore on macOS because there `wrapQtAppsHook` probably wraps not only `$out/bin/mscore` but also something in `$out/Applications/`, and users may need that.

This PR needs testing on macOS and possibly some changes to be enabled for macOS.
