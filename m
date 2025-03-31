From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluidsynth: Migrate to by-name
Date: Mon, 31 Mar 2025 05:19:21 +0000
Message-ID: <394762.rc2020423001@nixpkgs.nixlore.dev>
In-Reply-To: <394762.patch.d8537961e2d1@nixpkgs.nixlore.dev>
References: <394762@nixpkgs.nixlore.dev> <394762.patch.d8537961e2d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394762#discussion_r2020423001
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12920,8 +12920,12 @@ with pkgs;
>      hamlib = hamlib_4;
>    };
>  
> -  fluidsynth = callPackage ../applications/audio/fluidsynth {
> -    inherit (darwin.apple_sdk.frameworks) AppKit AudioUnit CoreAudio CoreMIDI CoreServices;
> +  fluidsynth = callPackage ../by-name/fl/fluidsynth/package.nix {

You could actually remove the entry from this file if you want.
Just pass "darwin" to your derivation instead of passing each individual Darwin packages.
