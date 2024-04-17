From: "mmarx" <mmarx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] electron: Add libnotify, pipewire, and several other runtime dependencies to RPATH; fixes desktop notifications and screenshare
Date: Wed, 17 Apr 2024 08:26:16 +0000
Message-ID: <303590.rc1568434859@nixpkgs.nixlore.dev>
In-Reply-To: <303590.rc1568410136@nixpkgs.nixlore.dev>
References: <303590@nixpkgs.nixlore.dev> <303590.rc1568410136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303590#discussion_r1568434859
X-GitHub-Login: mmarx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
> @@ -190,6 +193,23 @@ in (chromium.override { upstream-info = info.chromium; }).mkDerivation (base: {
> [...]
> +  postFixup =
> +    let
> +      libPath = lib.makeLibraryPath [
> +        libnotify
> +        pipewire
> +        stdenv.cc.cc.lib
> +        libsecret
> +        libpulseaudio

`teams-for-linux` and `webcord` had both in their `LD_LIBRARY_PATHS`; according to a comment, `teams` uses pulseaudio for meeting sound and pipewire for screensharing.
