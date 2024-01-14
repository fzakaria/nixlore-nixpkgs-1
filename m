From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: use drv version for aribcaption configureFlags logic
Date: Sun, 14 Jan 2024 10:13:30 +0000
Message-ID: <280784.rc1451700440@nixpkgs.nixlore.dev>
In-Reply-To: <280784.rc1451601684@nixpkgs.nixlore.dev>
References: <280784@nixpkgs.nixlore.dev> <280784.rc1451601684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280784#discussion_r1451700440
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -447,7 +447,7 @@ stdenv.mkDerivation (finalAttrs: {
>       */
>      (enableFeature withAlsa "alsa")
>      # FIXME: see if jellyfin-ffmpeg is already on a version >= 6.1 to use enableFeature
> -    (optionalString withAribcaption "--enable-libaribcaption")
> +    (optionalString (withAribcaption && lib.versionAtLeast finalAttrs.version "6.1") "--enable-libaribcaption")

Good point. I'll do that should my refactor preventing this issue in the first place fail. Let's merge this first to unbreak jellyfin.
