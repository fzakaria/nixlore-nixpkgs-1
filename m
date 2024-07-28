From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: fix compiling with llvm
Date: Sun, 28 Jul 2024 04:04:25 +0000
Message-ID: <329823.rc1694055563@nixpkgs.nixlore.dev>
In-Reply-To: <329823.rc1694040360@nixpkgs.nixlore.dev>
References: <329823@nixpkgs.nixlore.dev> <329823.rc1694040360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329823#discussion_r1694055563
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/elfutils/default.nix b/pkgs/development/tools/misc/elfutils/default.nix
> @@ -105,4 +105,6 @@ stdenv.mkDerivation rec {
>      license = with licenses; [ gpl2Only lgpl3Plus gpl3Plus ];
>      maintainers = with maintainers; [ eelco r-burns ];
>    };
> -}
> +} // lib.optionalAttrs (stdenv.targetPlatform.useLLVM or false) {
> +  NIX_CFLAGS_COMPILE = "-Wno-unused-private-field";
> +})

can add it to configure flags. seems like `stdenv.cc.isClang` might be a better fit for a test as this effects things compiled with clang, not just stdenvs with the full llvm toolchain.
`configureFlags = [...] ++ lib.optional stdenv.cc.isClang "CFLAGS=-Wno-unused-private-field";`

if configure is not cooperating then can do `env = lib.optionaAttrs stdenv.cc.isClang { NIX_CFLAGS_COMPILE = "the flag";};`
