From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quakespasm: fix build on Darwin
Date: Mon, 07 Oct 2024 00:54:19 +0000
Message-ID: <346972.rc1789333652@nixpkgs.nixlore.dev>
In-Reply-To: <346972.rc1789328073@nixpkgs.nixlore.dev>
References: <346972@nixpkgs.nixlore.dev> <346972.rc1789328073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346972#discussion_r1789333652
X-GitHub-Login: emilazy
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

Sounds reasonable. There’s already a patch to the Darwin Makefile so it could just be rolled into that.
