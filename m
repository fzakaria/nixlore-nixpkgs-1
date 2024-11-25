From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `flutterPackages-source.*.engine`: don't remove `gen`
Date: Mon, 25 Nov 2024 22:05:20 +0000
Message-ID: <359123.rc1857404204@nixpkgs.nixlore.dev>
In-Reply-To: <359123.rc1857383383@nixpkgs.nixlore.dev>
References: <359123@nixpkgs.nixlore.dev> <359123.rc1857383383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359123#discussion_r1857404204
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

i don't think so? for one, you *can* mix and match "engine built as `host_release`" and "app built with `flutter build --debug`", which produces an error message complaining about the nonexistence of `/nix/store/ac3bxkinmi0210zx8cxqxxbq4hq2p8p3-flutter-engine-36335019a8eab588c3c2ea783c618d90505be233/out/host_release/gen/flutter/lib/snapshot/vm_isolate_snapshot.bin`.

in general though, it's not clear that this is only used in debug builds? yes, in the specific issue i had, this only affects debug builds (of the app! not of the engine!), so it could make sense to only have it for that build configuration, but as you said, there are no packaging instructions, and *by the looks of it*, this directory is in general important and supposed to be kept. i *think* it's more correct to keep it always, but i don't actually know a use case where any part of it other than `gen/flutter/lib/snapshot/*` matters.
