From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: fix build with GCC 14
Date: Sun, 24 Nov 2024 23:11:17 +0000
Message-ID: <357774.rc1855572810@nixpkgs.nixlore.dev>
In-Reply-To: <357774.patch.c4f27b6a33c4@nixpkgs.nixlore.dev>
References: <357774@nixpkgs.nixlore.dev> <357774.patch.c4f27b6a33c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357774#discussion_r1855572810
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/cdrtools/default.nix b/pkgs/tools/cd-dvd/cdrtools/default.nix
> @@ -12,6 +12,11 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ m4 ];
>    buildInputs = if stdenv.hostPlatform.isDarwin then [ Carbon IOKit ] else [ acl libcap ];
>  
> +  env.CFLAGS = toString [
> +    "-Wno-error=implicit-int"
> +    "-Wno-error=implicit-function-declaration"
> +  ];

Non‐blocking nit: `lib.concatStringsSep " "` has less surprising behaviour in general (but they are equivalent in this case).
