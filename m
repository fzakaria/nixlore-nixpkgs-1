From: "nathanregner" <nathanregner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGraalvm: fix build on x86_64-darwin
Date: Fri, 29 Nov 2024 23:06:20 +0000
Message-ID: <360254.rc1863984577@nixpkgs.nixlore.dev>
In-Reply-To: <360254.patch.83b526817ad2@nixpkgs.nixlore.dev>
References: <360254@nixpkgs.nixlore.dev> <360254.patch.83b526817ad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360254#discussion_r1863984577
X-GitHub-Login: nathanregner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
> @@ -107,7 +110,10 @@ let
>        ++ lib.optional stdenv.hostPlatform.isLinux autoPatchelfHook;
>  
>      propagatedBuildInputs = [ setJavaClassPath zlib ]
> -      ++ lib.optional stdenv.hostPlatform.isDarwin darwin.apple_sdk_11_0.frameworks.Foundation;
> +      ++ lib.optionals (stdenv.hostPlatform.isDarwin && lib.versionOlder apple-sdk.version "11") [

Stolen from here: https://github.com/NixOS/nixpkgs/pull/351004#discussion_r1815645876
