From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Sun, 03 Aug 2025 00:10:15 +0000
Message-ID: <306767.c3146866909@nixpkgs.nixlore.dev>
In-Reply-To: <306767@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#issuecomment-3146866909
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Re: ongoing discussion about legality
I don't like using the argument of "others have done it, so why not now?" So I'll just say that nixpkgs is not a source-based distribution: we've already cleared a host of legal liability by refusing to build on hydra (via `lib.licenses.unfree` attribute).

The upstream repositories are hosted on Microsoft GitHub and aren't the target of any active or previous DMCA (if they were, they wouldn't be on GitHub with 1.5K user stars). One is required to provide their own copy of Perfect Dark for the program to start.

### Review 1

I want to get this over the finish line, so I'm adding myself as a maintainer, hello @PaulGrandperrin

#### Notable Changes (summary)
- General refactoring of various components: reordering argument lis and derivation attributes, clarifying comments, line wrapping too-long lines, using up-to-date nixpkgs semantics (like `finalAttrs` over `rec`)
- Updated to latest commit.
- Resolved issue with desktop icon not appearing by moving icon file to correct installation directory. I also removed the issue of `pd` being too generic of a executable name and replaced it with the qualified application domain name.
- Expanded supported platforms to `lib.platforms.linux` I've tested this package with my Apple M1 on NixOS and I haven't encountered any game-breaking regressions or failures. I don't see why this package wouldn't work on ARM other than that upstream does not test it (but I will, and if this changes I'll add a `meta.broken`). Darwin should also be looked at (I should really get on with booting back into MacOS and not being trapped in Linux :p)
- Add myself to `meta.maintainers` to put my own stake on this PR.

``` diff
diff --git a/pkgs/by-name/pe/perfect_dark/package.nix b/pkgs/by-name/pe/perfect_dark/package.nix
index bfee52322728..758a05594b83 100644
--- a/pkgs/by-name/pe/perfect_dark/package.nix
+++ b/pkgs/by-name/pe/perfect_dark/package.nix
@@ -1,18 +1,14 @@
 {
-  romID ? "ntsc-final",
-
   lib,
-
-  fetchFromGitHub,
   stdenv,
-
+  fetchFromGitHub,
   libGL,
   SDL2,
   zlib,
-
   pkg-config,
   cmake,
   python3,
+  romID ? "ntsc-final",
 }:
 let
   roms = [
@@ -22,22 +18,34 @@ let
   ];
 in
 assert lib.assertOneOf "romID" romID roms;
-  stdenv.mkDerivation rec {
+
+stdenv.mkDerivation (finalAttrs: {
   pname = "perfect_dark";
-  version = "0-unstable-2025-04-28";
+  version = "0-unstable-2025-07-22";

   src = fetchFromGitHub {
     owner = "fgsfdsfgs";
     repo = "perfect_dark";
-    rev = "816d83a0b544bfa1ae4c38e4456794e746085932";
-    hash = "sha256-2mvR0K7/xuBLAkKoN6b2cv+N6YUe3Emhp0k0iMforwA=";
+    rev = "6591281d9985b803b1c5af8bd4bebe4d890d2590";
+    hash = "sha256-z90cxk+g3OTJAsnoLio9x92ZxxaNtVyxRP5X7U9CCZ0=";
   };

-  buildInputs = [
-    libGL
-    SDL2
-    zlib
-  ];
+  postPatch =
+    # the project uses git to retrieve version informations but our
+    # fetcher deletes the .git so we replace the commands with the
+    # correct data directly
+    ''
+      substituteInPlace CMakeLists.txt \
+        --replace-fail "git rev-parse --short HEAD" \
+                       "echo ${builtins.substring 0 9 finalAttrs.src.rev}" \
+        --replace-fail "git rev-parse --abbrev-ref HEAD" \
+                       "echo port"
+    '' # point toward the compiled binary and not the shell wrapper
+    + ''
+      substituteInPlace dist/linux/io.github.fgsfdsfgs.perfect_dark.desktop \
+        --replace-fail "Exec=io.github.fgsfdsfgs.perfect_dark.sh" \
+                       "Exec=io.github.fgsfdsfgs.perfect_dark"
+    '';

   nativeBuildInputs = [
     pkg-config
@@ -45,72 +53,78 @@ assert lib.assertOneOf "romID" romID roms;
     python3
   ];

-  # the project uses git to retrieve version informations but our fetcher deletes the .git
-  # so we replace the commands with the correct data directly
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail 'git rev-parse --short HEAD' 'echo ${builtins.substring 0 9 src.rev}' \
-      --replace-fail 'git rev-parse --abbrev-ref HEAD' 'echo port'
-  '';
+  buildInputs = [
+    libGL
+    SDL2
+    zlib
+  ];

   enableParallelBuilding = true;

-  hardeningDisable = [ "format" ]; # otherwise fails to build
+  # fails to build if not set:
+  hardeningDisable = [ "format" ];
   hardeningEnable = [ "pie" ];

   preConfigure = ''
-    patchShebangs .
+    patchShebangs --build .
   '';

   cmakeFlags = [
-    "-DROMID=${romID}"
+    (lib.cmakeFeature "ROMID" romID)
   ];

   installPhase = ''
     runHook preInstall
-    pushd ..
-
-    install -Dm 755 build/pd.x86_64 $out/bin/pd
-
-    install -Dm 644 dist/linux/*.desktop -t $out/share/applications/
-    install -Dm 644 dist/linux/*.png -t $out/share/pixmaps/
-

+    pushd ..
+    install -Dm755 build/pd.* $out/bin/io.github.fgsfdsfgs.perfect_dark
+    install -Dm644 dist/linux/io.github.fgsfdsfgs.perfect_dark.desktop \
+                   -t $out/share/applications/
+    install -Dm644 dist/linux/io.github.fgsfdsfgs.perfect_dark.png \
+                   -t $out/share/icons/hicolor/scalable/apps/
+    install -Dm644 dist/linux/io.github.fgsfdsfgs.perfect_dark.metainfo.xml \
+                   -t $out/share/metainfo/
     popd
+
     runHook postInstall
   '';

   meta = {
-    homepage = "https://github.com/fgsfdsfgs/perfect_dark/";
     description = "Modern cross-platform port of Perfect Dark";
     longDescription = ''
-      This is a port of Ryan Dywer's decompilation of classic N64 shooter Perfect Dark to modern systems.
+      This is a port of Ryan Dywer's decompilation of classic N64
+      shooter Perfect Dark to modern systems.

-      You'll need to provide a copy of the ROM at $HOME/.local/share/perfectdark/data/pd.${romID}.z64 to launch to game.
+      You'll need to provide a copy of the ROM at
+      `$HOME/.local/share/perfectdark/data/pd.${romID}.z64` to launch
+      to game.

-      You can also change the ROM variant of this game with an expression like this:
+      You can also change the ROM variant of this game with an
+      expression like this:

       `pd.override { romID = "jpn-final" }`

       Supported romIDs are `${lib.generators.toPretty { } roms}`.

-      `ntsc-final` the default as it is the only recommended one by upstream.
+      `ntsc-final` the default as it is the only recommended one by
+      upstream.
     '';
-    mainProgram = "pd";
-    platforms = [
-      #"i686-linux"
-      "x86_64-linux"
-    ];
-    maintainers = with lib.maintainers; [ PaulGrandperrin ];
+    homepage = "https://github.com/fgsfdsfgs/perfect_dark/";
     license = with lib.licenses; [
       # perfect_dark, khrplatform.h, port/fast3d
       mit
       # tools/mkrom/gzip
       gpl3Plus
-      # the project's original work is licensed under MIT
-      # but a lot of it can be seen as a derivative work of an unfree piece of software
-      # we account for that here
+      # the project's original work is licensed under MIT but a lot of
+      # it can be seen as a derivative work of an unfree piece of
+      # software we account for that here
       unfree
     ];
+    maintainers = with lib.maintainers; [
+      normalcea
+      PaulGrandperrin
+    ];
+    mainProgram = "io.github.fgsfdsfgs.perfect_dark";
+    platforms = lib.platforms.linux;
   };
-}
+})

```
