From: "FlyingWombat" <FlyingWombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] av1an: vapoursynth support
Date: Tue, 30 Jul 2024 06:10:23 +0000
Message-ID: <330994.rc1696364397@nixpkgs.nixlore.dev>
In-Reply-To: <330994.rc1696312372@nixpkgs.nixlore.dev>
References: <330994@nixpkgs.nixlore.dev> <330994.rc1696312372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330994#discussion_r1696364397
X-GitHub-Login: FlyingWombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/av1an/package.nix b/pkgs/by-name/av/av1an/package.nix
> @@ -40,19 +43,24 @@ symlinkJoin {
> [...]
>          ++ lib.optional withX265 x265
> -        ++ lib.optional withVmaf libvmaf;
> +        ++ lib.optional withVmaf libvmaf
> +        ++ lib.optional withMkvtoolnix mkvtoolnix-cli;
>      in
>      ''
>        wrapProgram $out/bin/av1an \
> +        --prefix LD_LIBRARY_PATH : ${vapoursynth}/lib \

Here it is. Taken from https://github.com/nix-community/vs-overlay/blob/master/plugins/lsmashsource/default.nix with a change to the preConfigure hook.

```nix
{ lib,
  stdenv,
  fetchgit,
  pkg-config,
  meson,
  ninja,
  which,
  vapoursynth,
  ffmpeg,
  l-smash
}:

stdenv.mkDerivation {
  pname = "lsmashsource";
  version = "vA.5b";

  src = fetchFromGitHub {
    owner = "AkarinVS";
    repo = "L-SMASH-Works";
    rev = "vA.5b";
    sha256 = "sha256-B31RY6WmBk3CAzBxFaLri7ukKQBBLQY1dACSev/BqPs=";
  };

  preConfigure = ''
    patchShebangs .
    cd VapourSynth
    sed -i "s|install_dir: join_paths.*|install_dir: '$out/lib/vapoursynth',|" meson.build
  '';

  nativeBuildInputs = [ pkg-config meson ninja which ];
  buildInputs = [ vapoursynth ffmpeg l-smash ];

  meta = with lib; {
    description = "L-SMASH source plugin for VapourSynth";
    homepage = "https://github.com/AkarinVS/L-SMASH-Works";
    license = with licenses; [ isc lgpl21Plus ];
    maintainers = with maintainers; [ ];
    platforms = platforms.all;
  };
}

```

I'm a little hesitant to include it in this PR, because development seems to be stalled -- no ffmpeg_7 support yet. Should I add a commit to include lsmash in nixpkgs?
