From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql-shell-innovation: fix build on Linux
Date: Mon, 03 Feb 2025 13:44:02 +0000
Message-ID: <378425.rc1939400597@nixpkgs.nixlore.dev>
In-Reply-To: <378425.rc1938342448@nixpkgs.nixlore.dev>
References: <378425@nixpkgs.nixlore.dev> <378425.rc1938342448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378425#discussion_r1939400597
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mysql-shell/innovation.nix b/pkgs/development/tools/mysql-shell/innovation.nix
> @@ -114,6 +114,10 @@ stdenv.mkDerivation (finalAttrs: {
>      ++ lib.optionals stdenv.hostPlatform.isLinux [ libtirpc ]
>      ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.libutil ];
>  
> +  env = {
> +    ${if stdenv.cc.isGNU then "NIX_CFLAGS_COMPILE" else null} = "-Wno-error";

Clang on Darwin is fine. I tried downgrading GCC, but it didn’t work. I’m not familiar with C++, so I didn’t try adjusting the code.
