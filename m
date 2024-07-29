From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: fix compiling with clang
Date: Mon, 29 Jul 2024 08:52:29 +0000
Message-ID: <330252.rc1694846595@nixpkgs.nixlore.dev>
In-Reply-To: <330252.patch.f0c1ce4dc8d4@nixpkgs.nixlore.dev>
References: <330252@nixpkgs.nixlore.dev> <330252.patch.f0c1ce4dc8d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330252#discussion_r1694846595
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/x265/default.nix b/pkgs/development/libraries/x265/default.nix
> @@ -89,7 +92,9 @@ stdenv.mkDerivation rec {
>      (mkFlag ppaSupport "ENABLE_PPA")
>      (mkFlag vtuneSupport "ENABLE_VTUNE")
>      (mkFlag werrorSupport "WARNINGS_AS_ERRORS")
> -  ];
> +  ]
> +    # Clang does not support the endfunc directive so use GCC.
> +    ++ lib.optional (stdenv.cc.isClang && !stdenv.targetPlatform.isDarwin) "-DCMAKE_ASM_COMPILER=${gccStdenv.cc}/bin/${gccStdenv.cc.targetPrefix}gcc";

That seems cursed to me but if it works, it works I guess.
