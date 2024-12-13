From: "NewDawn0" <newdawn.v0.0+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/20] Formatting
Date: Fri, 13 Dec 2024 17:37:43 +0000
Message-ID: <364975.patch.5ec3a719cddb@nixpkgs.nixlore.dev>
In-Reply-To: <364975@nixpkgs.nixlore.dev>
References: <364975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364975/commits/5ec3a719cddb0bf7004852d1d9be7146ee6c0619
X-GitHub-Login: NewDawn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix             |  8 ++--
 pkgs/by-name/an/ansi-cheatsheet/package.nix |  4 +-
 pkgs/by-name/as/ascii-weather/package.nix   |  8 +++-
 pkgs/by-name/cd/cd-up/package.nix           |  7 +++-
 pkgs/by-name/cl/cli-notify/package.nix      |  2 +-
 pkgs/by-name/di/dirstack/package.nix        | 39 +++++++++----------
 pkgs/by-name/ex/extract/package.nix         | 42 ++++++++++++---------
 pkgs/by-name/ge/gen/package.nix             | 27 ++++++-------
 pkgs/by-name/ni/nixie-clock/package.nix     | 27 ++++++-------
 pkgs/by-name/no/note/package.nix            |  2 +-
 pkgs/by-name/sh/shredder/package.nix        |  2 +-
 pkgs/by-name/tr/translate/package.nix       | 34 ++++++++---------
 pkgs/by-name/vo/vocab/package.nix           |  6 +--
 13 files changed, 114 insertions(+), 94 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1e445516b430..7d56593d40d4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15809,9 +15809,11 @@
     email = "newdawn.v0.0+nixpkgs@gmail.com";
     github = "NewDawn0";
     githubId = 92283105;
-    keys = [{
-      fingerprint = "4E9A 21D3 494C DA43 7B0E  C24D F407 CF2A 2834 53F3";
-    }];
+    keys = [
+      {
+        fingerprint = "4E9A 21D3 494C DA43 7B0E  C24D F407 CF2A 2834 53F3";
+      }
+    ];
   };
   nezia = {
     email = "anthony@nezia.dev";
diff --git a/pkgs/by-name/an/ansi-cheatsheet/package.nix b/pkgs/by-name/an/ansi-cheatsheet/package.nix
index 6b4fb15f250e..b1be1eed19c2 100644
--- a/pkgs/by-name/an/ansi-cheatsheet/package.nix
+++ b/pkgs/by-name/an/ansi-cheatsheet/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation {
     rev = "6b6d3b991706247af90f3f72c67238144f77a928";
     hash = "sha256-/JRG5qZlEOUJ/R37bl8x8okwlVLjlXUcSg7VMkulY0M=";
   };
-  buildInputs = [zig];
+  buildInputs = [ zig ];
   buildPhase = ''
     export LIBRARY_PATH=/usr/lib
     export DYLD_LIBRARY_PATH=/usr/lib
@@ -28,7 +28,7 @@ stdenv.mkDerivation {
     description = "A cheatsheet for ansi escape codes";
     homepage = "https://github.com/NewDawn0/ansi";
     license = licenses.mit;
-    maintainers = [NewDawn0];
+    maintainers = [ NewDawn0 ];
     platforms = platforms.all;
   };
 }
diff --git a/pkgs/by-name/as/ascii-weather/package.nix b/pkgs/by-name/as/ascii-weather/package.nix
index 3728b82ce9f1..fb188d33fa11 100644
--- a/pkgs/by-name/as/ascii-weather/package.nix
+++ b/pkgs/by-name/as/ascii-weather/package.nix
@@ -15,7 +15,11 @@ stdenv.mkDerivation {
     rev = "70bf111647d064c3fcd0fe672b9fa697f4d060e4";
     hash = "sha256-Dcosx6iEnvFCMrmUS7gSLg8re5zl1BXWX/Nu6hr4Pgw=";
   };
-  buildInputs = [gcc gnumake ncurses];
+  buildInputs = [
+    gcc
+    gnumake
+    ncurses
+  ];
   buildPhase = "make build";
   installPhase = ''
     mkdir -p $out/bin
@@ -25,7 +29,7 @@ stdenv.mkDerivation {
     description = "An ascii screensaver displaying different weather types";
     homepage = "https://github.com/NewDawn0/asciiWeather";
     license = licenses.mit;
-    maintainers = [NewDawn0];
+    maintainers = [ NewDawn0 ];
     platforms = platforms.all;
   };
 }
diff --git a/pkgs/by-name/cd/cd-up/package.nix b/pkgs/by-name/cd/cd-up/package.nix
index 68f86c92884a..62a7fd566d8c 100644
--- a/pkgs/by-name/cd/cd-up/package.nix
+++ b/pkgs/by-name/cd/cd-up/package.nix
@@ -25,12 +25,15 @@ stdenv.mkDerivation {
   shellHook = ''
     source $out/lib/SOURCE_ME.sh
   '';
-  buildInputs = [gcc gnumake];
+  buildInputs = [
+    gcc
+    gnumake
+  ];
   buildPhase = "make build";
   meta = with lib; {
     description = "A fast way to go up relative directories";
     homepage = "https://github.com/NewDawn0/up";
-    maintainers = with maintainers; [NewDawn0];
+    maintainers = with maintainers; [ NewDawn0 ];
     license = licenses.mit;
   };
 }
diff --git a/pkgs/by-name/cl/cli-notify/package.nix b/pkgs/by-name/cl/cli-notify/package.nix
index e49924d5321b..c0d3a04663c6 100644
--- a/pkgs/by-name/cl/cli-notify/package.nix
+++ b/pkgs/by-name/cl/cli-notify/package.nix
@@ -18,7 +18,7 @@ buildGoModule {
   meta = with lib; {
     description = "Create forms and send notifications from the CLI";
     homepage = "https://github.com/NewDawn0/notify";
-    maintainers = with maintainers; [NewDawn0];
+    maintainers = with maintainers; [ NewDawn0 ];
     license = licenses.mit;
   };
 }
diff --git a/pkgs/by-name/di/dirstack/package.nix b/pkgs/by-name/di/dirstack/package.nix
index fde4f61b6d70..1e51a9e329ee 100644
--- a/pkgs/by-name/di/dirstack/package.nix
+++ b/pkgs/by-name/di/dirstack/package.nix
@@ -4,7 +4,8 @@
   lib,
   rustPlatform,
   stdenv,
-}: let
+}:
+let
   src = fetchFromGitHub {
     owner = "NewDawn0";
     repo = "dirStack";
@@ -14,30 +15,30 @@
   meta = with lib; {
     description = "A cd quicklist";
     homepage = "https://github.com/NewDawn0/dirStack";
-    maintainers = with maintainers; [NewDawn0];
+    maintainers = with maintainers; [ NewDawn0 ];
     license = licenses.mit;
   };
   pkg = rustPlatform.buildRustPackage {
     inherit meta src;
     pname = "dirStack";
     version = "1.0.0";
-    propagatedBuildInputs = [fzf];
+    propagatedBuildInputs = [ fzf ];
     cargoLock.lockFile = "${src}/Cargo.lock";
   };
 in
-  stdenv.mkDerivation {
-    inherit meta;
-    name = "dirStack-wrapped";
-    version = "1.0.0";
-    phases = ["installPhase"];
-    installPhase = ''
-      mkdir -p $out/bin $out/lib
-      cp ${pkg}/bin/dirStack $out/bin/
-      echo "#!/usr/bin/env bash" > $out/lib/SOURCE_ME.sh
-      $out/bin/dirStack --init >> $out/lib/SOURCE_ME.sh
-      chmod +x $out/lib/SOURCE_ME.sh
-    '';
-    shellHook = ''
-      source $out/lib/SOURCE_ME.sh
-    '';
-  }
+stdenv.mkDerivation {
+  inherit meta;
+  name = "dirStack-wrapped";
+  version = "1.0.0";
+  phases = [ "installPhase" ];
+  installPhase = ''
+    mkdir -p $out/bin $out/lib
+    cp ${pkg}/bin/dirStack $out/bin/
+    echo "#!/usr/bin/env bash" > $out/lib/SOURCE_ME.sh
+    $out/bin/dirStack --init >> $out/lib/SOURCE_ME.sh
+    chmod +x $out/lib/SOURCE_ME.sh
+  '';
+  shellHook = ''
+    source $out/lib/SOURCE_ME.sh
+  '';
+}
diff --git a/pkgs/by-name/ex/extract/package.nix b/pkgs/by-name/ex/extract/package.nix
index 83236578dcc5..73ab26e1155d 100644
--- a/pkgs/by-name/ex/extract/package.nix
+++ b/pkgs/by-name/ex/extract/package.nix
@@ -8,7 +8,8 @@
   stdenv,
   unzip,
   zstd,
-}: let
+}:
+let
   src = fetchFromGitHub {
     owner = "NewDawn0";
     repo = "ex";
@@ -16,19 +17,26 @@
     hash = "sha256-XDCBlaWTreKd3R10njsrhv7j0/OIsco7tcFjeG85mpE=";
   };
 in
-  stdenv.mkDerivation {
-    pname = "ex";
-    version = "1.0.0";
-    inherit src;
-    propagatedBuildInputs = [gnutar gzip libarchive p7zip unzip zstd];
-    installPhase = ''
-      mkdir -p "$out/bin";
-      cp "${src}/ex" $out/bin/ex
-    '';
-    meta = with lib; {
-      description = "A wrapper around extracting common archive formats";
-      homepage = "https://github.com/NewDawn0/ex";
-      license = licenses.mit;
-      maintainers = [NewDawn0];
-    };
-  }
+stdenv.mkDerivation {
+  pname = "ex";
+  version = "1.0.0";
+  inherit src;
+  propagatedBuildInputs = [
+    gnutar
+    gzip
+    libarchive
+    p7zip
+    unzip
+    zstd
+  ];
+  installPhase = ''
+    mkdir -p "$out/bin";
+    cp "${src}/ex" $out/bin/ex
+  '';
+  meta = with lib; {
+    description = "A wrapper around extracting common archive formats";
+    homepage = "https://github.com/NewDawn0/ex";
+    license = licenses.mit;
+    maintainers = [ NewDawn0 ];
+  };
+}
diff --git a/pkgs/by-name/ge/gen/package.nix b/pkgs/by-name/ge/gen/package.nix
index 2325af99be7b..eb7eb861afc0 100644
--- a/pkgs/by-name/ge/gen/package.nix
+++ b/pkgs/by-name/ge/gen/package.nix
@@ -2,7 +2,8 @@
   fetchFromGitHub,
   lib,
   rustPlatform,
-}: let
+}:
+let
   src = fetchFromGitHub {
     owner = "NewDawn0";
     repo = "gen";
@@ -10,17 +11,17 @@
     sha256 = "sha256-DNMsuN3NVWiGJL+b2Qa0lNCp3q0xm/6yFxNUHNbURmE=";
   };
 in
-  rustPlatform.buildRustPackage {
-    pname = "gen";
-    version = "1.0.0";
-    inherit src;
+rustPlatform.buildRustPackage {
+  pname = "gen";
+  version = "1.0.0";
+  inherit src;
 
-    cargoLock.lockFile = "${src}/Cargo.lock";
+  cargoLock.lockFile = "${src}/Cargo.lock";
 
-    meta = with lib; {
-      description = "An extensible project generator";
-      homepage = "https://github.com/NewDawn0/gen";
-      maintainers = with maintainers; [NewDawn0];
-      license = licenses.mit;
-    };
-  }
+  meta = with lib; {
+    description = "An extensible project generator";
+    homepage = "https://github.com/NewDawn0/gen";
+    maintainers = with maintainers; [ NewDawn0 ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/by-name/ni/nixie-clock/package.nix b/pkgs/by-name/ni/nixie-clock/package.nix
index 049ae73ef9d2..a8b2f67a4bbe 100644
--- a/pkgs/by-name/ni/nixie-clock/package.nix
+++ b/pkgs/by-name/ni/nixie-clock/package.nix
@@ -2,7 +2,8 @@
   fetchFromGitHub,
   lib,
   rustPlatform,
-}: let
+}:
+let
   src = fetchFromGitHub {
     owner = "NewDawn0";
     repo = "nixieClock";
@@ -10,17 +11,17 @@
     sha256 = "sha256-Lj98eghrucupnzdkMjGCPtGWO8NQ5ipQymsYUAl+XRU=";
   };
 in
-  rustPlatform.buildRustPackage {
-    name = "nixie-clock";
-    version = "1.0.0";
-    inherit src;
+rustPlatform.buildRustPackage {
+  name = "nixie-clock";
+  version = "1.0.0";
+  inherit src;
 
-    cargoLock.lockFile = "${src}/Cargo.lock";
+  cargoLock.lockFile = "${src}/Cargo.lock";
 
-    meta = with lib; {
-      description = "A commandline clock inside nixie tubes";
-      homepage = "https://github.com/NewDawn0/nixie-clock";
-      maintainers = with maintainers; [NewDawn0];
-      license = licenses.mit;
-    };
-  }
+  meta = with lib; {
+    description = "A commandline clock inside nixie tubes";
+    homepage = "https://github.com/NewDawn0/nixie-clock";
+    maintainers = with maintainers; [ NewDawn0 ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/by-name/no/note/package.nix b/pkgs/by-name/no/note/package.nix
index c230c44bd542..141b8c9eda4f 100644
--- a/pkgs/by-name/no/note/package.nix
+++ b/pkgs/by-name/no/note/package.nix
@@ -19,7 +19,7 @@ buildGoModule {
   meta = with lib; {
     description = "A tool for taking temporary notes";
     homepage = "https://github.com/NewDawn0/note";
-    maintainers = with maintainers; [NewDawn0];
+    maintainers = with maintainers; [ NewDawn0 ];
     license = licenses.mit;
   };
 }
diff --git a/pkgs/by-name/sh/shredder/package.nix b/pkgs/by-name/sh/shredder/package.nix
index fa559ec38a10..99482942429a 100644
--- a/pkgs/by-name/sh/shredder/package.nix
+++ b/pkgs/by-name/sh/shredder/package.nix
@@ -15,7 +15,7 @@ buildGoModule {
   meta = with lib; {
     description = "Secure file deletion for the paranoid ones";
     homepage = "https://github.com/NewDawn0/shredder";
-    maintainers = with maintainers; [NewDawn0];
+    maintainers = with maintainers; [ NewDawn0 ];
     license = licenses.mit;
   };
 }
diff --git a/pkgs/by-name/tr/translate/package.nix b/pkgs/by-name/tr/translate/package.nix
index aa4ca9777469..068c4b0f97e6 100644
--- a/pkgs/by-name/tr/translate/package.nix
+++ b/pkgs/by-name/tr/translate/package.nix
@@ -5,7 +5,8 @@
   libiconv,
   rustPlatform,
   stdenv,
-}: let
+}:
+let
   src = fetchFromGitHub {
     owner = "NewDawn0";
     repo = "tl";
@@ -13,21 +14,20 @@
     sha256 = "sha256-WFTB2cQxR8wvdwSzA1yLkEjahrjUWXcJy7tkpRjerBQ=";
   };
 in
-  rustPlatform.buildRustPackage {
-    pname = "tl";
-    version = "1.0.0";
-    inherit src;
+rustPlatform.buildRustPackage {
+  pname = "tl";
+  version = "1.0.0";
+  inherit src;
 
-    cargoLock.lockFile = "${src}/Cargo.lock";
-    buildInputs =
-      [libiconv]
-      ++ lib.optional stdenv.hostPlatform.isDarwin
-      darwin.apple_sdk.frameworks.SystemConfiguration;
+  cargoLock.lockFile = "${src}/Cargo.lock";
+  buildInputs = [
+    libiconv
+  ] ++ lib.optional stdenv.hostPlatform.isDarwin darwin.apple_sdk.frameworks.SystemConfiguration;
 
-    meta = with lib; {
-      description = "A cli translator using Google Translate";
-      homepage = "https://github.com/NewDawn0/tl";
-      license = licenses.mit;
-      maintainers = with maintainers; [NewDawn0];
-    };
-  }
+  meta = with lib; {
+    description = "A cli translator using Google Translate";
+    homepage = "https://github.com/NewDawn0/tl";
+    license = licenses.mit;
+    maintainers = with maintainers; [ NewDawn0 ];
+  };
+}
diff --git a/pkgs/by-name/vo/vocab/package.nix b/pkgs/by-name/vo/vocab/package.nix
index cd51fb625146..986334626af4 100644
--- a/pkgs/by-name/vo/vocab/package.nix
+++ b/pkgs/by-name/vo/vocab/package.nix
@@ -7,8 +7,8 @@
 python3Packages.buildPythonPackage {
   name = "vocab";
   version = "1.0.0";
-  propagagedBuildInputs = [translate];
-  buildInputs = with python3Packages; [setuptools];
+  propagagedBuildInputs = [ translate ];
+  buildInputs = with python3Packages; [ setuptools ];
   src = fetchFromGitHub {
     owner = "NewDawn0";
     repo = "vocab";
@@ -19,7 +19,7 @@ python3Packages.buildPythonPackage {
   meta = with lib; {
     description = "Learn vocabulary efficiently using the CLI";
     homepage = "https://github.com/NewDawn0/vocab";
-    maintainers = with maintainers; [NewDawn0];
+    maintainers = with maintainers; [ NewDawn0 ];
     license = licenses.mit;
   };
 }
