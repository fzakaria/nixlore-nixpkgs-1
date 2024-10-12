From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: fix darwin to linux cross-compilation
Date: Sat, 12 Oct 2024 01:07:30 +0000
Message-ID: <348010.rc1797515016@nixpkgs.nixlore.dev>
In-Reply-To: <348010.rc1797480722@nixpkgs.nixlore.dev>
References: <348010@nixpkgs.nixlore.dev> <348010.rc1797480722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348010#discussion_r1797515016
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
> @@ -84,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
>      done
>    '';
>  
> -  nativeBuildInputs = [ gettext perlPackages.perl makeWrapper pkg-config ]
> +  nativeBuildInputs = [ deterministic-host-uname gettext perlPackages.perl makeWrapper pkg-config ]

It’s better for native and cross builds to be the same whenever possible, so it should be fine as‐is.
