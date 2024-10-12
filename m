From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_13: build from filtered monorepoSrc
Date: Sat, 12 Oct 2024 15:54:13 +0000
Message-ID: <347887.rc1797722859@nixpkgs.nixlore.dev>
In-Reply-To: <347887.rc1797190494@nixpkgs.nixlore.dev>
References: <347887@nixpkgs.nixlore.dev> <347887.rc1797190494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347887#discussion_r1797722859
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/lld/default.nix b/pkgs/development/compilers/llvm/common/lld/default.nix
> @@ -19,21 +19,23 @@ let
> [...]
>        '(''${LLVM_MAIN_SRC_DIR}/' '('
>      mkdir -p libunwind/include
>      tar -xf "${libunwind.src}" --wildcards -C libunwind/include --strip-components=2 "libunwind-*/include/"
> -  '' + lib.optionalString (lib.versions.major release_version == "13" && stdenv.hostPlatform.isDarwin) ''
> +  '' + lib.optionalString (lib.versions.major release_version == "13") ''
>      substituteInPlace MachO/CMakeLists.txt --replace \
>        '(''${LLVM_MAIN_SRC_DIR}/' '(../'
>    '';

Thanks, I've updated the commit message!
