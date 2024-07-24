From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emscripten: 3.1.55 -> 3.1.64
Date: Wed, 24 Jul 2024 15:40:31 +0000
Message-ID: <326633.rc1690040455@nixpkgs.nixlore.dev>
In-Reply-To: <326633.patch.b8968a150de9@nixpkgs.nixlore.dev>
References: <326633@nixpkgs.nixlore.dev> <326633.patch.b8968a150de9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326633#discussion_r1690040455
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/emscripten/default.nix b/pkgs/development/compilers/emscripten/default.nix
> @@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
>    patches = [
>      (substituteAll {
>        src = ./0001-emulate-clang-sysroot-include-logic.patch;
> -      resourceDir = "${llvmEnv}/lib/clang/18/";
> +      resourceDir = "${llvmEnv}/lib/clang/19/";

You will want to use `lib.versions.major llvmEnv.version` instead of specifying the actual number.
