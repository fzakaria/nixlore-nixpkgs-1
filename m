From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] marytts: init at 5.2.1-unstable-2024-10-09, nixos/marytts: init
Date: Mon, 09 Dec 2024 11:06:54 +0000
Message-ID: <351933.rc1875790715@nixpkgs.nixlore.dev>
In-Reply-To: <351933.rc1874599988@nixpkgs.nixlore.dev>
References: <351933@nixpkgs.nixlore.dev> <351933.rc1874599988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351933#discussion_r1875790715
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marytts/package.nix b/pkgs/by-name/ma/marytts/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +    # We skip the GUI installer since frankly it is a PITA to get to work with a hardened systemd service,
> +    # and the imperative installation paradigm is not ideal either way while using Nix.
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.tests.nixos = nixosTests.marytts;

I'm pretty sure this is unnecessary as I've never put that around a nixosTest or seen it used before. Shouldn't cause any issues though

```
./pkgs/applications/misc/phoc/default.nix
23-, directoryListingUpdater
24:, nixosTests
25-, testers
--
84-  passthru = {
85:    tests.phosh = nixosTests.phosh;
86-    tests.version = testers.testVersion {

./pkgs/applications/misc/keepassxc/default.nix
40-
41:, nixosTests
42-}:
--
142-
143:  passthru.tests = nixosTests.keepassxc;
144-

./pkgs/applications/audio/mopidy/mopidy.nix
10-  pipewire,
11:  nixosTests,
12-}:
--
57-  passthru.tests = {
58:    inherit (nixosTests) mopidy;
59-  };

./pkgs/applications/audio/sfxr-qt/default.nix
11-, callPackage
12:, nixosTests
13-}:
--
50-    export-square-wave = callPackage ./test-export-square-wave {};
51:    sfxr-qt-starts = nixosTests.sfxr-qt;
52-  };

./pkgs/applications/editors/vscode/vscodium.nix
1:{ lib, stdenv, callPackage, fetchurl, nixosTests, commandLineArgs ? "", useVSCodeRipgrep ? stdenv.hostPlatform.isDarwin }:
2-
--
43-
44:    tests = nixosTests.vscodium;
45-

./pkgs/applications/audio/musescore/default.nix
32-, qttools
33:, nixosTests
34-, apple-sdk_11
--
159-
160:  passthru.tests = nixosTests.musescore;
161-

./pkgs/applications/editors/vscode/vscode.nix
5-, fetchurl
6:, nixosTests
7-, srcOnly
--
76-
77:    tests = { inherit (nixosTests) vscode-remote-ssh; };
78-

./pkgs/applications/kde/konsole.nix
1-{
2:  mkDerivation, lib, nixosTests,
3-  extra-cmake-modules, kdoctools,
--
25-
26:  passthru.tests.test = nixosTests.terminal-emulators.konsole;
27-
./pkgs/development/python-modules/private-gpt/default.nix
27-  # tests
28:  nixosTests,
29-}:
--
97-  passthru.tests = {
98:    inherit (nixosTests) private-gpt;
99-  };

./pkgs/development/python-modules/qtile/default.nix
31-  xkbcommon,
32:  nixosTests,
33-  extraPackages ? [ ],
--
96-  passthru = {
97:    tests.qtile = nixosTests.qtile;
98-    providedSessions = [ "qtile" ];

./pkgs/development/python-modules/recipe-scrapers/default.nix
13-  pythonOlder,
14:  nixosTests,
15-}:
--
54-    tests = {
55:      inherit (nixosTests) mealie tandoor-recipes;
56-    };
```

cc @SuperSandro2000
