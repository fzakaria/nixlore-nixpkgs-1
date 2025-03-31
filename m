From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluidsynth: Migrate to by-name.
Date: Mon, 31 Mar 2025 15:31:32 +0000
Message-ID: <394942.rc2021274884@nixpkgs.nixlore.dev>
In-Reply-To: <394942.patch.1ebd0f5a5c39@nixpkgs.nixlore.dev>
References: <394942@nixpkgs.nixlore.dev> <394942.patch.1ebd0f5a5c39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394942#discussion_r2021274884
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluidsynth/package.nix b/pkgs/by-name/fl/fluidsynth/package.nix
> @@ -1,6 +1,10 @@
> [...]
> -, AppKit, AudioUnit, CoreAudio, CoreMIDI, CoreServices
> +{ stdenv, darwin ? {}, lib, fetchFromGitHub, buildPackages, pkg-config, cmake,
> +  alsa-lib, glib, libjack2, libsndfile, libpulseaudio,
> +  AppKit    ? (if stdenv.hostPlatform.isDarwin then darwin.apple_sdk.frameworks.AppKit    else null),
> +  AudioUnit ? (if stdenv.hostPlatform.isDarwin then darwin.apple_sdk.frameworks.AudioUnit else null),
> +  CoreAudio ? (if stdenv.hostPlatform.isDarwin then darwin.apple_sdk.frameworks.CoreAudio else null),
> +  CoreMIDI  ? (if stdenv.hostPlatform.isDarwin then darwin.apple_sdk.frameworks.CoreMIDI  else null),
> +  CoreServices ? (if stdenv.hostPlatform.isDarwin then darwin.apple_sdk.frameworks.CoreServices else null)

Replace all of that just by `darwin`
