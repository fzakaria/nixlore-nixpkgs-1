From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: fix darwin to linux cross-compilation
Date: Fri, 11 Oct 2024 22:52:03 +0000
Message-ID: <348010.rc1797480722@nixpkgs.nixlore.dev>
In-Reply-To: <348010.patch.9dab1c76b5cc@nixpkgs.nixlore.dev>
References: <348010@nixpkgs.nixlore.dev> <348010.patch.9dab1c76b5cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348010#discussion_r1797480722
X-GitHub-Login: szlend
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

I can also make this optional when `buildPlatform` and `hostPlatform` differ if that's preferred.
