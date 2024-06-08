From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] castxml: unbreak binary by adding llvm to buildInputs
Date: Sat, 08 Jun 2024 04:19:50 +0000
Message-ID: <318140.rc1631866058@nixpkgs.nixlore.dev>
In-Reply-To: <318140.rc1631865850@nixpkgs.nixlore.dev>
References: <318140@nixpkgs.nixlore.dev> <318140.rc1631865850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318140#discussion_r1631866058
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/castxml/package.nix b/pkgs/by-name/ca/castxml/package.nix
> @@ -39,32 +39,28 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      zlib
>    ] ++ lib.optionals (!stdenv.isDarwin) [
>      libclang
>    ];
>  
> -  cmakeFlags = [
> -    (lib.cmakeOptionType "path" "CLANG_RESOURCE_DIR" "${lib.getDev libclang}")
> +  cmakeFlags = let clangVersionMajor = builtins.elemAt (lib.strings.splitString "." libclang.version) 0; in [

P.P.S.: there is few to no need of using blocks of indirectio,  when the function is already on `lib` scope.
