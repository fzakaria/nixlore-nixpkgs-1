From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `flutterPackages-source.*.engine`: don't remove `gen`
Date: Thu, 28 Nov 2024 06:31:25 +0000
Message-ID: <359123.rc1861580330@nixpkgs.nixlore.dev>
In-Reply-To: <359123.rc1857383383@nixpkgs.nixlore.dev>
References: <359123@nixpkgs.nixlore.dev> <359123.rc1857383383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359123#discussion_r1861580330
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

I'd like to share a project I found called `cargo flutter`, which integrates with Flutter and Cargo to provide a way to build embedded apps all in one.

It has absolutely no inherent knowledge of the engine build profiles. In fact, it seems to primarily want these for cross compilation? because it's working with two of them at any given time. But the build profile is a completely different parameter. There's also a not-exactly-secret third option called `--profile` which doesn't clearly align with a flavor of the engine.

It also makes use of [a `frontend_server` present in this `/gen/` directory](https://github.com/flutter-rs/cargo-flutter/blob/017b71f70339da5c227464c1c2cb944f61376052/src/flutter.rs#L100-L103), which is required to compile a Dart/Flutter project ahead of time (required for release builds).

So, while it can mix and match with any engine as mentioned, it is the case that even if we only consider {release engine, release app} and {debug engine, debug app}, then:

- the issue I reported requires a `/gen/` artifact in debug mode, *and*
- building an AOT executable (as seen in e.g. `cargo-flutter`) requires a `/gen/` artifact in release mode

so no, I don't think it should be pruned for either of our engine build profiles (is there a standard name for this? it's confusing to clearly disambiguate from the app build profile, and also from like, a `--profile` build)
