From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: norisk-client
Date: Wed, 16 Oct 2024 13:10:50 +0000
Message-ID: <348132.c2416800483@nixpkgs.nixlore.dev>
In-Reply-To: <348132@nixpkgs.nixlore.dev>
References: <348132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348132#issuecomment-2416800483
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've been slowly trying this out and have gotten far enough except I'm stuck a bit. If you have any insight on it you could share it with me.
> ```nix
> {
>   lib,
>   stdenv,
>   fetchFromGitHub,
>   rustPlatform,
>   cargo-tauri,
>   nodejs,
>   wrapGAppsHook4,
>   darwin,
>   pkg-config,
>   gtk4,
>   webkitgtk_4_1,
>   libsoup,
>   openssl,
>   importNpmLock,
>   glib-networking,
> }:
> let
>   pname = "noriskclient-launcher";
>   version = "0.5.10";
> 
>   src = fetchFromGitHub {
>     owner = "NoRiskClient";
>     repo = "noriskclient-launcher";
>     rev = "v${version}";
>     hash = "sha256-WaDAP7Oy28QY4wKVXYW82wN1wCT3QhkBXeUoEiSIfME=";
>   };
> 
>   # Set our Tauri source directory
>   cargoRoot = "src-tauri";
>   buildAndTestSubdir = cargoRoot;
> 
> in
> stdenv.mkDerivation {
>   inherit
>     pname
>     version
>     src
>     buildAndTestSubdir
>     ;
> 
>   npmDeps = importNpmLock.buildNodeModules {
>     npmRoot = "${src}/";
>     inherit nodejs;
>   };
> 
>   cargoDeps = rustPlatform.importCargoLock {
>     lockFile = "${src}/${cargoRoot}/Cargo.lock";
>     outputHashes = {
>       "fix-path-env-0.0.0" = "sha256-kSpWO2qMotpsYKJokqUWCUzGGmNOazaREDLjke4/CtE=";
>       "tauri-plugin-fs-watch-0.0.0" = "sha256-4Y0Vbd14QWqI3NFcgvfMrXVvGvuA1spXibCXpjHdR9s=";
> 
>     };
>   };
> 
>   postPatch = ''
>     ln -s "${src}/src-tauri/Cargo.lock" Cargo.lock
>   '';
>   nativeBuildInputs = [
>     importNpmLock.hooks.linkNodeModulesHook
>     nodejs
>     rustPlatform.cargoSetupHook
>     cargo-tauri.hook
>     rustPlatform.cargoCheckHook
>     pkg-config
>     wrapGAppsHook4
>   ];
> 
>   buildInputs =
>     [ openssl ]
>     ++ lib.optionals stdenv.isLinux [
>       gtk4
>       libsoup
>       glib-networking
>       webkitgtk_4_1
>     ]
>     ++ lib.optionals stdenv.isDarwin (
>       with darwin.apple_sdk.frameworks;
>       [
>         AppKit
>         CoreServices
>         Security
>         WebKit
>       ]
>     );
> 
>   meta = {
>     description = "Noriskclient launcher written in tauri (svelte + rust";
>     homepage = "https://github.com/NoRiskClient/noriskclient-launcher";
>     license = lib.licenses.gpl3Only;
>     maintainers = with lib.maintainers; [ genga898 ];
>     mainProgram = "noriskclient-launcher";
>     platforms = lib.platforms.all;
>   };
> }
> 
> ```
> Logs without using `cargo-tauri.hook`:
> ```nix
> this derivation will be built:
>   /nix/store/6sxzzvkwc0a50s0qjpaxyk4phgx1x88s-noriskclient-launcher-0.5.10.drv
> building '/nix/store/6sxzzvkwc0a50s0qjpaxyk4phgx1x88s-noriskclient-launcher-0.5.10.drv'...
> noriskclient-launcher> Using linkNodeModulesHook shell hook
> noriskclient-launcher> Using linkNodeModulesHook preConfigure hook
> noriskclient-launcher> Running phase: unpackPhase
> noriskclient-launcher> unpacking source archive /nix/store/h33nxld382sgm1rvp5jv2h4lrggnvnjk-source
> noriskclient-launcher> source root is source
> noriskclient-launcher> Executing cargoSetupPostUnpackHook
> noriskclient-launcher> Finished cargoSetupPostUnpackHook
> noriskclient-launcher> Running phase: patchPhase
> noriskclient-launcher> Executing cargoSetupPostPatchHook
> noriskclient-launcher> Validating consistency between /build/source/Cargo.lock and /build/cargo-vendor-dir/Cargo.lock
> noriskclient-launcher> Finished cargoSetupPostPatchHook
> noriskclient-launcher> Running phase: updateAutotoolsGnuConfigScriptsPhase
> noriskclient-launcher> Running phase: configurePhase
> noriskclient-launcher> Executing linkNodeModulesHook
> noriskclient-launcher> Finished executing linkNodeModulesShellHook
> noriskclient-launcher> no configure script, doing nothing
> noriskclient-launcher> Running phase: buildPhase
> noriskclient-launcher> no Makefile or custom buildPhase, doing nothing
> noriskclient-launcher> Running phase: glibPreInstallPhase
> noriskclient-launcher> Running phase: glibPreInstallPhase
> noriskclient-launcher> Running phase: glibPreInstallPhase
> noriskclient-launcher> Running phase: installPhase
> noriskclient-launcher> no Makefile or custom installPhase, doing nothing
> noriskclient-launcher> Running phase: glibPreFixupPhase
> noriskclient-launcher> Running phase: glibPreFixupPhase
> noriskclient-launcher> Running phase: glibPreFixupPhase
> noriskclient-launcher> Running phase: gappsWrapperArgsHook
> noriskclient-launcher> Running phase: dropIconThemeCache
> noriskclient-launcher> Running phase: dropIconThemeCache
> noriskclient-launcher> Running phase: dropIconThemeCache
> noriskclient-launcher> Running phase: fixupPhase
> noriskclient-launcher> mkdir: cannot create directory '/nix/store/dz6kcn0969c7zqzd8h7xhfagkds8f58r-noriskclient-launcher-0.5.10/usr': No such file or directory
> error: builder for '/nix/store/6sxzzvkwc0a50s0qjpaxyk4phgx1x88s-noriskclient-launcher-0.5.10.drv' failed with exit code 1;
> ```
>
> When using `cargo-tauri.hook`:
> ```nix
> nb -E 'with import <nixpkgs> {}; callPackage ./default.nix {}' --log-format bar-with-logs # shell alias command for nix-build
> error:
>        … while calling the 'derivationStrict' builtin
>          at <nix/derivation-internal.nix>:34:12:
>            33|
>            34|   strict = derivationStrict drvAttrs;
>              |            ^
>            35|
> 
>        … while evaluating derivation 'noriskclient-launcher-0.5.10'
>          whose name attribute is located at /nix/store/ikqwa22s92nhsqfvldvisyw5ghnzlwsv-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:336:7
> 
>        … while evaluating attribute 'nativeBuildInputs' of derivation 'noriskclient-launcher-0.5.10'
>          at /nix/store/ikqwa22s92nhsqfvldvisyw5ghnzlwsv-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:380:7:
>           379|       depsBuildBuild              = elemAt (elemAt dependencies 0) 0;
>           380|       nativeBuildInputs           = elemAt (elemAt dependencies 0) 1;
>              |       ^
>           381|       depsBuildTarget             = elemAt (elemAt dependencies 0) 2;
> 
>        (stack trace truncated; use '--show-trace' to show the full, detailed trace)
> 
>        error: attribute 'hook' missing
>        at /home/genga/Documents/nix_pkg/youtube-tui/default.nix:63:5:
>            62|     rustPlatform.cargoSetupHook
>            63|     cargo-tauri.hook
>              |     ^
>            64|     rustPlatform.cargoCheckHook
> 
> ```
I am not at my computer right now, so I can't help immediately, but I see some misconceptions in the expression.
I'll provide some feedback when I get home in a few hours.

Until then I advise that you look at another package that uses buildRustPackage combined with cargo-tauri.hook
