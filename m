From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nv-codec-headers-12: 12.0.16.0 -> 12.1.14.0; ffmpeg: 6.0 -> 6.1; jellyfin-ffmpeg: 6.0-7 -> 6.0.1-1
Date: Tue, 28 Nov 2023 08:38:25 +0000
Message-ID: <270429.rc1407401081@nixpkgs.nixlore.dev>
In-Reply-To: <270429.patch.e126469d4775@nixpkgs.nixlore.dev>
References: <270429@nixpkgs.nixlore.dev> <270429.patch.e126469d4775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270429#discussion_r1407401081
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jellyfin-ffmpeg/default.nix b/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
> @@ -1,21 +1,18 @@
> [...]
>  , fetchFromGitHub
>  , lib
>  }:
>  
> -(ffmpeg_6-full.override {
> -  nv-codec-headers-11 = nv-codec-headers-12;
> -}).overrideAttrs (old: rec {
> +ffmpeg_6-full.overrideAttrs (old: rec {

@justinas while we're here: What are you using ffmpeg-full here? What features are missing in the regular ffmpeg configuration? Full is intended for power users to optionally install into their systems with no regard for closure size, not for other programs to use.
