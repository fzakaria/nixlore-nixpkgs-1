From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nv-codec-headers-12: 12.0.16.0 -> 12.1.14.0; ffmpeg: 6.0 -> 6.1; jellyfin-ffmpeg: 6.0-7 -> 6.0.1-1
Date: Mon, 27 Nov 2023 21:58:20 +0000
Message-ID: <270429.rc1406804205@nixpkgs.nixlore.dev>
In-Reply-To: <270429.rc1406784771@nixpkgs.nixlore.dev>
References: <270429@nixpkgs.nixlore.dev> <270429.rc1406784771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270429#discussion_r1406804205
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jellyfin-ffmpeg/default.nix b/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
> @@ -1,21 +1,32 @@
> [...]
> -  nv-codec-headers-11 = nv-codec-headers-12;
> -}).overrideAttrs (old: rec {
> +(ffmpeg_6-full
> +.override { # As upstream will not update to 6.1, they will wait until ffmpeg 7 come out
> +  openal = openal.override {
> +    pipewire = pipewire.override {
> +      ffmpeg = ffmpeg.overrideAttrs {
> +        version = "6.0.1";

Like this?
