From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] x16: move from commanderx16
Date: Sun, 10 Dec 2023 20:20:07 +0000
Message-ID: <273409.patch.5f0c17edea43@nixpkgs.nixlore.dev>
In-Reply-To: <273409@nixpkgs.nixlore.dev>
References: <273409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273409/commits/5f0c17edea433b360b76bb425d21f0157a8a61aa
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now they live under x16 attribute.
Since the old names are easier to use and remember, they should be kept as
non-removable aliases.
---
 .../emulators/commanderx16/emulator.nix       | 56 -----------------
 .../emulators/commanderx16/rom.nix            | 57 -----------------
 .../emulators/commanderx16/run.nix            | 37 -----------
 pkgs/by-name/x1/x16/package.nix               | 62 +++++++++++++++++++
 pkgs/by-name/x1/x16/rom.nix                   | 57 +++++++++++++++++
 pkgs/by-name/x1/x16/run.nix                   | 38 ++++++++++++
 pkgs/top-level/all-packages.nix               | 12 ++--
 7 files changed, 161 insertions(+), 158 deletions(-)
 delete mode 100644 pkgs/applications/emulators/commanderx16/emulator.nix
 delete mode 100644 pkgs/applications/emulators/commanderx16/rom.nix
 delete mode 100644 pkgs/applications/emulators/commanderx16/run.nix
 create mode 100644 pkgs/by-name/x1/x16/package.nix
 create mode 100644 pkgs/by-name/x1/x16/rom.nix
 create mode 100644 pkgs/by-name/x1/x16/run.nix

diff --git a/pkgs/applications/emulators/commanderx16/emulator.nix b/pkgs/applications/emulators/commanderx16/emulator.nix
deleted file mode 100644
index 9da865057739..000000000000
--- a/pkgs/applications/emulators/commanderx16/emulator.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, SDL2
-, zlib
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "x16-emulator";
-  version = "44";
-
-  src = fetchFromGitHub {
-    owner = "X16Community";
-    repo = "x16-emulator";
-    rev = "r${finalAttrs.version}";
-    hash = "sha256-NDtfbhqGldxtvWQf/t6UnMRjI2DR7JYKbm2KFAMZhHY=";
-  };
-
-  postPatch = ''
-    substituteInPlace Makefile \
-      --replace '/bin/echo' 'echo'
-  '';
-
-  dontConfigure = true;
-
-  buildInputs = [
-    SDL2
-    zlib
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm 755 -t $out/bin/ x16emu
-    install -Dm 444 -t $out/share/doc/x16-emulator/ README.md
-
-    runHook postInstall
-  '';
-
-  passthru = {
-    # upstream project recommends emulator and rom to be synchronized; passing
-    # through the version is useful to ensure this
-    inherit (finalAttrs) version;
-  };
-
-  meta = {
-    homepage = "https://cx16forum.com/";
-    description = "The official emulator of CommanderX16 8-bit computer";
-    changelog = "https://github.com/X16Community/x16-emulator/blob/r${finalAttrs.version}/RELEASES.md";
-    license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-    mainProgram = "x16emu";
-    inherit (SDL2.meta) platforms;
-    broken = stdenv.isAarch64; # ofborg fails to compile it
-  };
-})
diff --git a/pkgs/applications/emulators/commanderx16/rom.nix b/pkgs/applications/emulators/commanderx16/rom.nix
deleted file mode 100644
index c272faa706aa..000000000000
--- a/pkgs/applications/emulators/commanderx16/rom.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cc65
-, python3
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "x16-rom";
-  version = "44";
-
-  src = fetchFromGitHub {
-    owner = "X16Community";
-    repo = "x16-rom";
-    rev = "r${finalAttrs.version}";
-    hash = "sha256-x/U+8e869mkWZKmCiW2fZKGB9un2cFXNclemwxbAjLQ=";
-  };
-
-  nativeBuildInputs = [
-    cc65
-    python3
-  ];
-
-  postPatch = ''
-    patchShebangs findsymbols scripts/
-    substituteInPlace Makefile \
-    --replace '/bin/echo' 'echo'
-  '';
-
-  dontConfigure = true;
-
-  makeFlags = [ "PRERELEASE_VERSION=${finalAttrs.version}" ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm 444 -t $out/share/x16-rom/ build/x16/rom.bin
-    install -Dm 444 -t $out/share/doc/x16-rom/ README.md
-
-    runHook postInstall
-  '';
-
-  passthru = {
-    # upstream project recommends emulator and rom to be synchronized; passing
-    # through the version is useful to ensure this
-    inherit (finalAttrs) version;
-  };
-
-  meta = {
-    homepage = "https://github.com/X16Community/x16-rom";
-    description = "ROM file for CommanderX16 8-bit computer";
-    license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-    inherit (cc65.meta) platforms;
-    broken = stdenv.isDarwin && stdenv.isAarch64;
-  };
-})
diff --git a/pkgs/applications/emulators/commanderx16/run.nix b/pkgs/applications/emulators/commanderx16/run.nix
deleted file mode 100644
index 1f14fdb223c7..000000000000
--- a/pkgs/applications/emulators/commanderx16/run.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ runtimeShell
-, symlinkJoin
-, writeTextFile
-}:
-
-{ emulator, rom }:
-
-assert emulator.version == rom.version;
-
-let
-  runScript = writeTextFile {
-    name = "run-x16";
-    text = ''
-      #!${runtimeShell}
-
-      defaultRom="${rom}/share/x16-rom/rom.bin"
-
-      exec "${emulator}/bin/x16emu" -rom $defaultRom "$@"
-    '';
-    executable = true;
-    destination = "/bin/run-x16";
-  };
-in
-symlinkJoin {
-  name = "run-x16-${emulator.version}";
-
-  paths = [
-    emulator
-    rom
-    runScript
-  ];
-}
-# TODO [ AndersonTorres ]:
-
-# 1. Parse the command line in order to allow the user to set an optional
-# rom-file
-# 2. generate runScript based on symlinkJoin (maybe a postBuild?)
diff --git a/pkgs/by-name/x1/x16/package.nix b/pkgs/by-name/x1/x16/package.nix
new file mode 100644
index 000000000000..b01b706f746b
--- /dev/null
+++ b/pkgs/by-name/x1/x16/package.nix
@@ -0,0 +1,62 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, SDL2
+, callPackage
+, zlib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "x16-emulator";
+  version = "44";
+
+  src = fetchFromGitHub {
+    owner = "X16Community";
+    repo = "x16-emulator";
+    rev = "r${finalAttrs.version}";
+    hash = "sha256-NDtfbhqGldxtvWQf/t6UnMRjI2DR7JYKbm2KFAMZhHY=";
+  };
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace '/bin/echo' 'echo'
+  '';
+
+  dontConfigure = true;
+
+  buildInputs = [
+    SDL2
+    zlib
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm 755 -t $out/bin/ x16emu
+    install -Dm 444 -t $out/share/doc/x16-emulator/ README.md
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    # upstream project recommends emulator and rom to be synchronized; passing
+    # through the version is useful to ensure this
+    inherit (finalAttrs) version;
+    emulator = finalAttrs.finalPackage;
+    rom = callPackage ./rom.nix { };
+    run = (callPackage ./run.nix { }){
+      inherit (finalAttrs.finalPackage) emulator rom;
+    };
+  };
+
+  meta = {
+    homepage = "https://cx16forum.com/";
+    description = "The official emulator of CommanderX16 8-bit computer";
+    changelog = "https://github.com/X16Community/x16-emulator/blob/r${finalAttrs.version}/RELEASES.md";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    mainProgram = "x16emu";
+    inherit (SDL2.meta) platforms;
+    broken = stdenv.isAarch64; # ofborg fails to compile it
+  };
+})
diff --git a/pkgs/by-name/x1/x16/rom.nix b/pkgs/by-name/x1/x16/rom.nix
new file mode 100644
index 000000000000..c272faa706aa
--- /dev/null
+++ b/pkgs/by-name/x1/x16/rom.nix
@@ -0,0 +1,57 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cc65
+, python3
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "x16-rom";
+  version = "44";
+
+  src = fetchFromGitHub {
+    owner = "X16Community";
+    repo = "x16-rom";
+    rev = "r${finalAttrs.version}";
+    hash = "sha256-x/U+8e869mkWZKmCiW2fZKGB9un2cFXNclemwxbAjLQ=";
+  };
+
+  nativeBuildInputs = [
+    cc65
+    python3
+  ];
+
+  postPatch = ''
+    patchShebangs findsymbols scripts/
+    substituteInPlace Makefile \
+    --replace '/bin/echo' 'echo'
+  '';
+
+  dontConfigure = true;
+
+  makeFlags = [ "PRERELEASE_VERSION=${finalAttrs.version}" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm 444 -t $out/share/x16-rom/ build/x16/rom.bin
+    install -Dm 444 -t $out/share/doc/x16-rom/ README.md
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    # upstream project recommends emulator and rom to be synchronized; passing
+    # through the version is useful to ensure this
+    inherit (finalAttrs) version;
+  };
+
+  meta = {
+    homepage = "https://github.com/X16Community/x16-rom";
+    description = "ROM file for CommanderX16 8-bit computer";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    inherit (cc65.meta) platforms;
+    broken = stdenv.isDarwin && stdenv.isAarch64;
+  };
+})
diff --git a/pkgs/by-name/x1/x16/run.nix b/pkgs/by-name/x1/x16/run.nix
new file mode 100644
index 000000000000..274e98afecca
--- /dev/null
+++ b/pkgs/by-name/x1/x16/run.nix
@@ -0,0 +1,38 @@
+{ runtimeShell
+, symlinkJoin
+, writeTextFile
+}:
+
+{ emulator, rom }:
+
+assert emulator.version == rom.version;
+
+let
+  runScript = writeTextFile {
+    name = "run-x16";
+    text = ''
+      #!${runtimeShell}
+
+      defaultRom="${rom}/share/x16-rom/rom.bin"
+
+      exec "${emulator}/bin/x16emu" -rom $defaultRom "$@"
+    '';
+    executable = true;
+    destination = "/bin/run-x16";
+  };
+in
+symlinkJoin {
+  name = "run-x16-${emulator.version}";
+
+  paths = [
+    emulator
+    rom
+    runScript
+  ];
+}
+# TODO [ AndersonTorres ]:
+
+# 1. Parse the command line in order to allow the user to set an optional
+# rom-file
+# 2. generate runScript based on symlinkJoin (maybe a postBuild?)
+# 3. a NixOS module to abstract the runner
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4f3ef401937f..660608ae0a6a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2956,14 +2956,10 @@ with pkgs;
     branch = "early-access";
   };
 
-  ### APPLICATIONS/EMULATORS/COMMANDERX16
-
-  x16-emulator = callPackage ../applications/emulators/commanderx16/emulator.nix { };
-  x16-rom = callPackage ../applications/emulators/commanderx16/rom.nix { };
-  x16-run = (callPackage ../applications/emulators/commanderx16/run.nix { }) {
-    emulator = x16-emulator;
-    rom = x16-rom;
-  };
+  # Aliases kept here because they are easier to use
+  x16-emulator = x16.emulator;
+  x16-rom = x16.rom;
+  x16-run = x16.run;
 
   yabause = libsForQt5.callPackage ../applications/emulators/yabause {
     freeglut = null;
