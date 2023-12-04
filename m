From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nv-codec-headers: 12.0.16.0 -> 12.1.14.0, ffmpeg: 6.0 -> 6.1, jellyfin-ffmpeg: 6.0-7 -> 6.0.1-1
Date: Mon, 04 Dec 2023 01:49:25 +0000
Message-ID: <271905.rc1413288982@nixpkgs.nixlore.dev>
In-Reply-To: <271905.rc1413286837@nixpkgs.nixlore.dev>
References: <271905@nixpkgs.nixlore.dev> <271905.rc1413286837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271905#discussion_r1413288982
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
> @@ -148,6 +148,11 @@ let
>  
>        depsBuildBuild = [ buildPackages.stdenv.cc ];
>  
> +      # FIXME: see if it stills necessary and remove on next release
> +      patches = [
> +        ./ffmpeg-6.1.patch

no, because it patches the changelog of an unreleased version, while the released version obviously doesn't have a changelog section for an unreleased version (unless there's an option to skip certain hunks)
