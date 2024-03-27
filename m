From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: gate `elfutils` on `lib.meta.availableOn stdenv.hostPlatform elfutils`
Date: Wed, 27 Mar 2024 14:46:11 +0000
Message-ID: <299250.rc1541268003@nixpkgs.nixlore.dev>
In-Reply-To: <299250.patch.a41f24a3c99d@nixpkgs.nixlore.dev>
References: <299250@nixpkgs.nixlore.dev> <299250.patch.a41f24a3c99d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299250#discussion_r1541268003
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gnat-bootstrap/default.nix b/pkgs/development/compilers/gnat-bootstrap/default.nix
> @@ -67,8 +67,9 @@ in {
>      zlib
>    ] ++ lib.optionals stdenv.buildPlatform.isLinux [
>      autoPatchelfHook
> -    elfutils
>      glibc
> +  ] ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform elfutils) [

Causes a rebuild due to order differences.
