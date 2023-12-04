From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nv-codec-headers: 12.0.16.0 -> 12.1.14.0, ffmpeg: 6.0 -> 6.1, jellyfin-ffmpeg: 6.0-7 -> 6.0.1-1
Date: Mon, 04 Dec 2023 02:36:11 +0000
Message-ID: <271905.rc1413307901@nixpkgs.nixlore.dev>
In-Reply-To: <271905.rc1413286837@nixpkgs.nixlore.dev>
References: <271905@nixpkgs.nixlore.dev> <271905.rc1413286837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271905#discussion_r1413307901
X-GitHub-Login: marsam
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

fetchpatch can skip files with `excludes`:
```nix
fetchpatch {
  url = "https://github.com/MusicPlayerDaemon/MPD/commit/50c1e3738a672f933560247b5527d365d17b1c02.patch"; 
  hash = "sha256-99XL3Yb1f9yrD0p+Ssn1HfAHrVoO/ky6bp3e1n1+yvg="; 
  excludes = [ "NEWS" ]; 
};
```
