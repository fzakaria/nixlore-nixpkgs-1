From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `flutterPackages-source.*.engine`: don't remove `gen`
Date: Tue, 26 Nov 2024 02:52:05 +0000
Message-ID: <359123.rc1857692229@nixpkgs.nixlore.dev>
In-Reply-To: <359123.rc1857383383@nixpkgs.nixlore.dev>
References: <359123@nixpkgs.nixlore.dev> <359123.rc1857383383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359123#discussion_r1857692229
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

> for one, you _can_ mix and match "engine built as `host_release`" and "app built with `flutter build --debug`", which produces an error message complaining about the nonexistence of `/nix/store/ac3bxkinmi0210zx8cxqxxbq4hq2p8p3-flutter-engine-36335019a8eab588c3c2ea783c618d90505be233/out/host_release/gen/flutter/lib/snapshot/vm_isolate_snapshot.bin`.

Hmm, I thought you can only use a debug engine to run debug snapshots and release engines can only run release snapshots?
