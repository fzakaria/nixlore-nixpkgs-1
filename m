From: "pylasnier" <pylasnier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: project-slippi/Ishiiruka (not in nixpkgs)
Date: Tue, 06 Aug 2024 23:56:30 +0000
Message-ID: <332856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332856
X-GitHub-Login: pylasnier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not a nixpkgs package, but I'm building the [Ishiiruka](https://github.com/project-slippi/Ishiiruka) dolphin-emu fork from project-slippi. It was previously building but doesn't anymore on unstable.

 ### Steps To Reproduce

slippi.nix:
```
 { fetchFromGitHub
 , dolphin-emu
 , rustPlatform
 , glib
 , rustc
 , cargo
 , gtk3
 , wxGTK32
 }:
 
 dolphin-emu.overrideAttrs (new: old: {
   pname = "slippi";
   version = "3.4.2";
 
   name = "${new.pname}-${new.version}-netplay";
 
   src = fetchFromGitHub {
     owner = "project-slippi";
     repo = "Ishiiruka";
     rev = "v${new.version}";
     hash = "sha256-zvjGKneUjOXsRkWuNNK2X0MwfduCYGA9Sp0osa9fQsU=";
     fetchSubmodules = true;
   };
 
   cargoRoot = "Externals/SlippiRustExtensions";
 
   cargoDeps = rustPlatform.importCargoLock {
     lockFile = "${new.src}/${new.cargoRoot}/Cargo.lock";
     outputHashes = {
       "cpal-0.15.2" = "sha256-4C7YWUx6SZnZy6pwy0CCL3yPgaMflN1atN3cUNMbcmU=";
     };
   };
 
   cmakeFlags = [
     "-DLINUX_LOCAL_DEV=true"
     "-DGTK3_GLIBCONFIG_INCLUDE_DIR=${glib.out}/lib/glib-2.0/include"
     "-DCMAKE_SKIP_BUILD_RPATH=ON"
   ];
 
   # Needed to build on stable
   dontPatch = true;
 
   postBuild = '' 
       cp -r -n ../Data/Sys/ Binaries/ 
       cp -r Binaries/ $out 
       mkdir -p $out/lib 
       cp $build/build/source/build/Source/Core/DolphinWX/libslippi_rust_extensions.so $out/lib 
       mkdir -p $out/bin 
     '';
     
   installPhase = '' 
       wrapProgram "$out/dolphin-emu" \ 
         --set "GDK_BACKEND" "x11" 
       ln -s $out/dolphin-emu $out/bin/slippi-netplay 
     '';
 
   nativeBuildInputs = old.nativeBuildInputs ++ [
     rustc
     cargo
     rustPlatform.cargoSetupHook
   ];
 
   buildInputs = old.buildInputs ++ [
     gtk3
     wxGTK32
   ];
 })
```
default.nix:
```
let pkgs = import <nixpkgs> { }; in pkgs.callPackage ./slippi.nix { }
```
Steps:
1. Run `nix-build` on `nixos-unstable`

 ### Build log

 `libslippi_rust_extensions.so` is built by the Rust submodule from the Ishiiruka repo. Fails with:

 ```
 [100%] Linking CXX executable ../../../Binaries/dolphin-emu
/nix/store/qsx2xqqm0lp6d8hi86r4y0rz5v9m62wn-binutils-2.42/bin/ld: cannot find -lslippi-rust-extensions: No such file or directory
collect2: error: ld returned 1 exit status
make[2]: *** [Source/Core/DolphinWX/CMakeFiles/dolphin-emu.dir/build.make:1434: Binaries/dolphin-emu] Error 1
make[1]: *** [CMakeFiles/Makefile2:1426: Source/Core/DolphinWX/CMakeFiles/dolphin-emu.dir/all] Error 2
make: *** [Makefile:166: all] Error 2
 ```
[Full log](https://gist.github.com/pylasnier/669f2054e1ee66996dd8bb5f191724c3)

 ### Additional context

 The build breaks after the [staging-next 2024-07-20](https://github.com/NixOS/nixpkgs/commit/a5b2fe73740c3b1a1835bb1335d30b88c276924c) merge. I'm new to this so I don't know if I've got this right, but I believe it is commit `146dfa0d0fbcfc03d002fa12204dfb8eaebb6f2d` in the staging-next merge which initially breaks the build, but with a different error in the raptor2 package which later gets patched in `ce2b619afbb13e14abc60e6b8001cbfa8e14b246` leading to the final error.

 ### Notify maintainers

 @reckenrode @vcunat for those specific commits (sorry if you aren't the right people to notify, I believe these are the changes which broke it?)

 ### Metadata

 ```console
 [user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
  - system: `"x86_64-linux"`
  - host os: `Linux 6.6.43, NixOS, 24.11 (Vicuna), 24.11pre661606.d04953086551`
  - multi-user?: `yes`
  - sandbox: `yes`
  - version: `nix-env (Nix) 2.18.5`
  - channels(root): `"home-manager, nixos, stable"`
  - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```
 ---

 Add a :+1: [reaction] to [issues you find important].

 [reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
 [issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/332856
