From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nv-codec-headers-12: 12.0.16.0 -> 12.1.14.0; ffmpeg: 6.0 -> 6.1; jellyfin-ffmpeg: 6.0-7 -> 6.0.1-1
Date: Mon, 27 Nov 2023 22:16:46 +0000
Message-ID: <270429.rc1406826201@nixpkgs.nixlore.dev>
In-Reply-To: <270429.patch.628c6e0be7e2@nixpkgs.nixlore.dev>
References: <270429@nixpkgs.nixlore.dev> <270429.patch.628c6e0be7e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270429#discussion_r1406826201
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -334,7 +334,7 @@ stdenv.mkDerivation (finalAttrs: {
>    src = fetchgit {
>      url = "https://git.ffmpeg.org/ffmpeg.git";
>      rev = "n${finalAttrs.version}";
> -    inherit sha256;
> +    inherit hash;

I think the issue with hashes is here. The problem is the same as I [originally suggested](https://github.com/NixOS/nixpkgs/pull/270429#pullrequestreview-1751434986), but it applies to `hash` rather than the rev (which correctly uses `finalAttrs`)..

You should be able to fix either by overriding `src` together with version, or using the `import ../../ffmpeg/generic.nix { ... }` pattern.
