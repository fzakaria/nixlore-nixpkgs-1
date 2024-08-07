From: "souxd" <souxd@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doom-bcc: 2018-01-04 -> zt-bcc 0.9.0 deleted: pkgs/games/doom-ports/zdoom/bcc-git.nix deleted: pkgs/games/doom-ports/zdoom/bcc-warning-fix.patch new file: pkgs/games/doom-ports/zdoom/zt-bcc.nix modified: pkgs/top-level/aliases.nix modified: pkgs/top-level/all-packages.nix
Date: Wed, 07 Aug 2024 09:02:22 +0000
Message-ID: <332951.patch.bd493d3f9089@nixpkgs.nixlore.dev>
In-Reply-To: <332951@nixpkgs.nixlore.dev>
References: <332951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332951/commits/bd493d3f908979cac222ea5fc1a95830531ab798
X-GitHub-Login: souxd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/doom-ports/zdoom/bcc-git.nix       | 33 -----------------
 .../doom-ports/zdoom/bcc-warning-fix.patch    | 25 -------------
 pkgs/games/doom-ports/zdoom/zt-bcc.nix        | 35 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 +-
 5 files changed, 37 insertions(+), 59 deletions(-)
 delete mode 100644 pkgs/games/doom-ports/zdoom/bcc-git.nix
 delete mode 100644 pkgs/games/doom-ports/zdoom/bcc-warning-fix.patch
 create mode 100644 pkgs/games/doom-ports/zdoom/zt-bcc.nix

diff --git a/pkgs/games/doom-ports/zdoom/bcc-git.nix b/pkgs/games/doom-ports/zdoom/bcc-git.nix
deleted file mode 100644
index 5263ef9bac32..000000000000
--- a/pkgs/games/doom-ports/zdoom/bcc-git.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib, stdenv, fetchFromGitHub }:
-
-stdenv.mkDerivation {
-  pname = "doom-bcc";
-  version = "unstable-2018-01-04";
-
-  src = fetchFromGitHub {
-    owner = "wormt";
-    repo = "bcc";
-    rev = "d58b44d9f18b28fd732c27113e5607a454506d19";
-    sha256 = "1m83ip40ln61qrvb1fbgaqbld2xip9n3k817lwkk1936pml9zcrq";
-  };
-
-  enableParallelBuilding = true;
-  makeFlags = ["CC=${stdenv.cc.targetPrefix}cc"];
-
-  patches = [ ./bcc-warning-fix.patch ];
-
-  installPhase = ''
-    mkdir -p $out/{bin,lib,share/doc}
-    install -m755 bcc $out/bin/bcc
-    cp -av doc $out/share/doc/bcc
-    cp -av lib $out/lib/bcc
-  '';
-
-  meta = with lib; {
-    description = "Compiler for Doom/Hexen scripts (ACS, BCS)";
-    mainProgram = "bcc";
-    homepage = "https://github.com/wormt/bcc";
-    license = licenses.mit;
-    maintainers = with maintainers; [ertes];
-  };
-}
diff --git a/pkgs/games/doom-ports/zdoom/bcc-warning-fix.patch b/pkgs/games/doom-ports/zdoom/bcc-warning-fix.patch
deleted file mode 100644
index 4a352cb1e471..000000000000
--- a/pkgs/games/doom-ports/zdoom/bcc-warning-fix.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From c6ac05c96b7908ccd35f3908fc0f13650b0583c0 Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Ertugrul=20S=C3=B6ylemez?= <esz@posteo.de>
-Date: Sat, 3 Feb 2018 17:08:54 +0100
-Subject: [PATCH] Remove -Werror
-
----
- Makefile | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/Makefile b/Makefile
-index bbe2c75..3357d2d 100644
---- a/Makefile
-+++ b/Makefile
-@@ -4,7 +4,7 @@ EXE=bcc
- BUILD_DIR=build
- CC=gcc
- INCLUDE=-Isrc -I src/parse
--OPTIONS=-Wall -Werror -Wno-unused -std=c99 -pedantic -Wstrict-aliasing \
-+OPTIONS=-Wall -Wno-unused -std=c99 -pedantic -Wstrict-aliasing \
- 	-Wstrict-aliasing=2 -Wmissing-field-initializers -D_BSD_SOURCE \
- 	-D_DEFAULT_SOURCE $(INCLUDE)
- VERSION_FILE=$(BUILD_DIR)/version.c
--- 
-2.15.1
-
diff --git a/pkgs/games/doom-ports/zdoom/zt-bcc.nix b/pkgs/games/doom-ports/zdoom/zt-bcc.nix
new file mode 100644
index 000000000000..64452eb5ad2e
--- /dev/null
+++ b/pkgs/games/doom-ports/zdoom/zt-bcc.nix
@@ -0,0 +1,35 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, pkg-config
+}:
+
+stdenv.mkDerivation rec {
+  pname = "zt-bcc";
+  version = "0.9.0";
+
+  src = fetchFromGitHub {
+    owner = "zeta-group";
+    repo = pname;
+    rev = version;
+    hash = "sha256-dY4Q9gJ+I7ySEMFllRmJ7G/EzNwQpf7J95lL5mx3zxA=";
+  };
+
+  prePatch = ''
+    substituteInPlace Makefile \
+      --replace -Werror -Wno-error
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -D zt-bcc $out/bin/zt-bcc
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/zeta-group/zt-bcc";
+    description = "Maintaned fork of Positron's original ACS/ACS95/BCS compiler.";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e831bd025759..97ddcbc15eba 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -339,6 +339,7 @@ mapAliases ({
   dolphin-emu-beta = dolphin-emu; # Added 2023-02-11
   dolphinEmu = dolphin-emu; # Added 2021-11-10
   dolphinEmuMaster = dolphin-emu-beta; # Added 2021-11-10
+  doom-bcc = zt-bcc; # Added 2024-08-07
   dot-http = throw "'dot-http' has been removed: abandoned by upstream. Use hurl instead."; # Added 2023-01-16
   dotty = scala_3; # Added 2023-08-20
   dotnet-netcore = dotnet-runtime; # Added 2021-10-07
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5b57eaa779bd..9322707e192a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35523,7 +35523,7 @@ with pkgs;
 
   fmodex = callPackage ../games/doom-ports/zandronum/fmod.nix { };
 
-  doom-bcc = callPackage ../games/doom-ports/zdoom/bcc-git.nix { };
+  zt-bcc = callPackage ../games/doom-ports/zdoom/zt-bcc.nix { };
 
   zdbsp = callPackage ../games/doom-ports/zdoom/zdbsp.nix { };
 
