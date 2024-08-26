From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: Enable CURL so llvm-symbolizer supports debuginfod lookups
Date: Mon, 26 Aug 2024 22:42:25 +0000
Message-ID: <336550.rc1731907420@nixpkgs.nixlore.dev>
In-Reply-To: <336550.patch.58966d88d8c0@nixpkgs.nixlore.dev>
References: <336550@nixpkgs.nixlore.dev> <336550.patch.58966d88d8c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336550#discussion_r1731907420
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -399,6 +402,8 @@ stdenv.mkDerivation (rec {
>          nativeInstallFlags
>        ])
>      )
> +  ] ++ optionals enableDebuginfod [
> +    "-DLLVM_ENABLE_CURL=ON"

Should use one of the CMake option functions in lib
