From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpv: 0.37.0 -> 0.38.0
Date: Sun, 21 Apr 2024 01:53:09 +0000
Message-ID: <304349.rc1573487612@nixpkgs.nixlore.dev>
In-Reply-To: <304349.rc1573353211@nixpkgs.nixlore.dev>
References: <304349@nixpkgs.nixlore.dev> <304349.rc1573353211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304349#discussion_r1573487612
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33223,7 +33223,7 @@ with pkgs;
>    shaka-packager = callPackage ../applications/video/shaka-packager { };
>  
>    # Wraps without triggering a rebuild
> -  wrapMpv = callPackage ../applications/video/mpv/wrapper.nix { };
> +  inherit (mpv-unwrapped) wrapMpv;

`aliases.nix` triggers ofBorg banishing mechanisms.
