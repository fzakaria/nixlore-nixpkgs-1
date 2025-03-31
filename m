From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluidsynth: Migrate to by-name.
Date: Mon, 31 Mar 2025 15:12:32 +0000
Message-ID: <394942.rc2021242815@nixpkgs.nixlore.dev>
In-Reply-To: <394942.patch.1ebd0f5a5c39@nixpkgs.nixlore.dev>
References: <394942@nixpkgs.nixlore.dev> <394942.patch.1ebd0f5a5c39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394942#discussion_r2021242815
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluidsynth/package.nix b/pkgs/by-name/fl/fluidsynth/package.nix
> @@ -1,6 +1,10 @@
> -{ stdenv, lib, fetchFromGitHub, buildPackages, pkg-config, cmake
> -, alsa-lib, glib, libjack2, libsndfile, libpulseaudio
> -, AppKit, AudioUnit, CoreAudio, CoreMIDI, CoreServices
> +{ stdenv, darwin ? {}, lib, fetchFromGitHub, buildPackages, pkg-config, cmake,
> +  alsa-lib, glib, libjack2, libsndfile, libpulseaudio,
> +  AppKit    ? (if stdenv.hostPlatform.isDarwin then darwin.apple_sdk.frameworks.AppKit    else null),

Normally you can just drop all Darwin frameworks, they are not needed after a recent SDK pattern change.
