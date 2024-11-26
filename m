From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `flutterPackages-source.*.engine`: don't remove `gen`
Date: Tue, 26 Nov 2024 05:39:50 +0000
Message-ID: <359123.rc1857811925@nixpkgs.nixlore.dev>
In-Reply-To: <359123.rc1857383383@nixpkgs.nixlore.dev>
References: <359123@nixpkgs.nixlore.dev> <359123.rc1857383383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359123#discussion_r1857811925
X-GitHub-Login: sodiboo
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

There probably is some runtime restriction didn't yet observe, since I haven't gotten that far yet. At the very least, the *Dart* debug engine supports JIT compilation, whereas the *Dart* release engine does not. So, perhaps debug builds require this additional capability. I'm not aware of any other difference in the *Flutter* engine, only in the *Dart* engine it relies on.

But when building the snapshots, you can specify either engine mode for either type of snapshot. There is no requirement they be aligned at that step.
