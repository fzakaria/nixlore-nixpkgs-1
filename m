From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nv-codec-headers: 12.0.16.0 -> 12.1.14.0, ffmpeg: 6.0 -> 6.1, jellyfin-ffmpeg: 6.0-7 -> 6.0.1-1
Date: Sat, 13 Jan 2024 23:58:07 +0000
Message-ID: <271905.c1890798785@nixpkgs.nixlore.dev>
In-Reply-To: <271905@nixpkgs.nixlore.dev>
References: <271905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271905#issuecomment-1890798785
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This broke jellyfin-ffmpeg. It now fails with:
> 
> ```
> Unknown option "--enable-libaribcaption".
> ```
> 
> It can be fixed with
> 
> ```diff
> diff --git a/pkgs/development/libraries/jellyfin-ffmpeg/default.nix b/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
> index 7109a5d6dfd1..f519fb15b9b9 100644
> --- a/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
> +++ b/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
> @@ -4,7 +4,7 @@
>  , lib
>  }:
>  
> -ffmpeg_6-full.overrideAttrs (old: rec {
> +(ffmpeg_6-full.override { withAribcaption = false; }).overrideAttrs (old: rec {
>    pname = "jellyfin-ffmpeg";
>    version = "6.0.1-1";
> ```
> 
> But I have no idea if this is actually an acceptable fix. It looks like jellyfin-ffmpeg has not been updated with ffmpeg 6.1

First of all, jellyfin-ffmpeg will just be updated in version 7 of ffmpeg. This is a known issue and it's being discussed [here](https://github.com/NixOS/nixpkgs/issues/280645) and in the PRs associated with the issue.
