From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quakespasm: fix build on Darwin
Date: Mon, 07 Oct 2024 00:51:52 +0000
Message-ID: <346972.rc1789332408@nixpkgs.nixlore.dev>
In-Reply-To: <346972.rc1789328073@nixpkgs.nixlore.dev>
References: <346972@nixpkgs.nixlore.dev> <346972.rc1789328073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346972#discussion_r1789332408
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/quakespasm/default.nix b/pkgs/games/quakespasm/default.nix
> @@ -20,6 +20,12 @@ stdenv.mkDerivation rec {
>      ./quakespasm-darwin-makefile-improvements.patch
>    ];
>  
> +  # Quakespasm tries to set a 10.6 deployment target, but that’s too low for SDL2.
> +  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    substituteInPlace Makefile.darwin \
> +      --replace-fail '-mmacosx-version-min=10.6' "-mmacosx-version-min=$MACOSX_DEPLOYMENT_TARGET"

Probably the way to go is to use sed to delete the lines that try to set the version. It uses different ones depending on the platform.
