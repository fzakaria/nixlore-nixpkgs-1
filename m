From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glslang: fix build on riscv
Date: Tue, 28 Nov 2023 14:18:11 +0000
Message-ID: <270542.rc1407835687@nixpkgs.nixlore.dev>
In-Reply-To: <270542.rc1407497665@nixpkgs.nixlore.dev>
References: <270542@nixpkgs.nixlore.dev> <270542.rc1407497665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270542#discussion_r1407835687
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/glslang/default.nix b/pkgs/development/compilers/glslang/default.nix
> @@ -26,6 +26,8 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ cmake python3 bison jq ];
>  
> +  env.LDFLAGS = lib.optionalString stdenv.hostPlatform.isRiscV "-latomic";

Copied the line from `pkgs/by-name/cm/cmake/package.nix`
