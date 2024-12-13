From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] muvm: init from krun as 0.2.0
Date: Fri, 13 Dec 2024 23:45:38 +0000
Message-ID: <347792.rc1884656064@nixpkgs.nixlore.dev>
In-Reply-To: <347792.patch.2d2050d2eef5@nixpkgs.nixlore.dev>
References: <347792@nixpkgs.nixlore.dev> <347792.patch.2d2050d2eef5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347792#discussion_r1884656064
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libkrun/package.nix b/pkgs/by-name/li/libkrun/package.nix
> @@ -61,10 +63,13 @@ stdenv.mkDerivation (finalAttrs: {
>      ++ lib.optional withSound pipewire
>      ++ lib.optional sevVariant openssl;
>  
> +  env.LIBCLANG_PATH = "${llvmPackages.clang-unwrapped.lib}/lib/libclang.so";

Please use `rustPlatform.bindgenHook`
