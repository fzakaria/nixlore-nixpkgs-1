From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.compiler-rt: use `$SDKROOT` to fix Darwin static
Date: Mon, 18 Nov 2024 19:23:57 +0000
Message-ID: <357042.rc1847131495@nixpkgs.nixlore.dev>
In-Reply-To: <357042.patch.dde9606751a8@nixpkgs.nixlore.dev>
References: <357042@nixpkgs.nixlore.dev> <357042.patch.dde9606751a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357042#discussion_r1847131495
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -184,6 +183,13 @@ stdenv.mkDerivation ({
>        --replace-fail 'find_program(CODESIGN codesign)' ""
>    '';
>  
> +  preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''

there is an `inherit preConfigure` at the bottom of the file that kicks in when `version < 16` which will need to be merged in with this one.
