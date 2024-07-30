From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: fix compiling with clang
Date: Tue, 30 Jul 2024 06:01:19 +0000
Message-ID: <330252.rc1696355381@nixpkgs.nixlore.dev>
In-Reply-To: <330252.rc1694846473@nixpkgs.nixlore.dev>
References: <330252@nixpkgs.nixlore.dev> <330252.rc1694846473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330252#discussion_r1696355381
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/x265/default.nix b/pkgs/development/libraries/x265/default.nix
> @@ -66,7 +67,9 @@ stdenv.mkDerivation rec {
>      })
>      # Fix detection of NEON (and armv6 build) :
>      ./fix-neon-detection.patch
> -  ];
> +  ]
> +    # CMake files require a bit of patching
> +    ++ lib.optional (stdenv.cc.isClang && !stdenv.targetPlatform.isDarwin) ./fix-clang-asm.patch;

Please add the link as a comment.
