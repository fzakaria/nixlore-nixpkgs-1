From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `flutterPackages-source.*.engine`: don't remove `gen`
Date: Mon, 25 Nov 2024 21:43:40 +0000
Message-ID: <359123.rc1857383383@nixpkgs.nixlore.dev>
In-Reply-To: <359123.patch.edbb4903fa48@nixpkgs.nixlore.dev>
References: <359123@nixpkgs.nixlore.dev> <359123.patch.edbb4903fa48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359123#discussion_r1857383383
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/engine/package.nix b/pkgs/development/compilers/flutter/engine/package.nix
> @@ -312,7 +312,7 @@ stdenv.mkDerivation (finalAttrs: {
>    installPhase = ''
>      runHook preInstall
>  
> -    rm -rf $out/out/$outName/{obj,gen,exe.unstripped,lib.unstripped,zip_archives}
> +    rm -rf $out/out/$outName/{obj,exe.unstripped,lib.unstripped,zip_archives}

Shouldn't this be conditional based on the build mode?
