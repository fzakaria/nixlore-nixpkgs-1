From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixelorama: Pin Godot version
Date: Sun, 25 May 2025 19:11:13 +0000
Message-ID: <410887.rc2106283183@nixpkgs.nixlore.dev>
In-Reply-To: <410887.rc2106277190@nixpkgs.nixlore.dev>
References: <410887@nixpkgs.nixlore.dev> <410887.rc2106277190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410887#discussion_r2106283183
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixelorama/package.nix b/pkgs/by-name/pi/pixelorama/package.nix
> @@ -35,6 +35,17 @@ stdenv.mkDerivation (finalAttrs: {
>      godot
>    ];
>  
> +  # Pixelorama is tightly coupled to the version of Godot that it is meant to be built with,
> +  # and Godot does not follow semver, they break things in minor releases.
> +  preConfigure = ''
> +    godot_ver="${lib.versions.majorMinor godot.version}"
> +    godot_expected=$(sed -n -E 's/.*Pixelorama uses Godot ([0-9]+\.[0-9]+).*/\1/p' README.md)

I have no idea about Godot tbh, so, I saw this line, but wasn’t sure about it. If you think it’s ok to match on it, then sure.
