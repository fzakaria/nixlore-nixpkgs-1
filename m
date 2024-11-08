From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify: 1.2.45.454.gc16ec9f6 -> 1.2.48.405.gf2c48e6f
Date: Fri, 08 Nov 2024 10:24:47 +0000
Message-ID: <354030.rc1834093596@nixpkgs.nixlore.dev>
In-Reply-To: <354030.rc1834046899@nixpkgs.nixlore.dev>
References: <354030@nixpkgs.nixlore.dev> <354030.rc1834046899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354030#discussion_r1834093596
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify/linux.nix b/pkgs/applications/audio/spotify/linux.nix
> @@ -146,6 +146,7 @@ stdenv.mkDerivation {
>  
>        rpath="$out/share/spotify:$libdir"
>  
> +      chmod +w "$out/share/spotify/spotify"

The permission has changed in the new snap package, but `patchelf` requires the file to be writable.
