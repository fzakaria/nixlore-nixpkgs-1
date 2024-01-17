From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] stella: migrate to by-name
Date: Wed, 17 Jan 2024 01:27:43 +0000
Message-ID: <281434.patch.f8b7805dd07f@nixpkgs.nixlore.dev>
In-Reply-To: <281434@nixpkgs.nixlore.dev>
References: <281434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281434/commits/f8b7805dd07f7f890e82efd2aea79c00a2f7eb98
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/emulators/stella/default.nix | 45 -------------------
 pkgs/by-name/st/stella/package.nix            | 45 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 45 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/applications/emulators/stella/default.nix
 create mode 100644 pkgs/by-name/st/stella/package.nix

diff --git a/pkgs/applications/emulators/stella/default.nix b/pkgs/applications/emulators/stella/default.nix
deleted file mode 100644
index 593845cca61c..000000000000
--- a/pkgs/applications/emulators/stella/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, pkg-config
-, SDL2
-}:
-
-stdenv.mkDerivation rec {
-  pname = "stella";
-  version = "6.7";
-
-  src = fetchFromGitHub {
-    owner = "stella-emu";
-    repo = pname;
-    rev = version;
-    hash = "sha256-E8vbBbsVMOSY3iSSE+UCwBwmfHU7Efmre1cYlexVZ+E=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = [
-    SDL2
-  ];
-
-  meta = with lib;{
-    homepage = "https://stella-emu.github.io/";
-    description = "An open-source Atari 2600 VCS emulator";
-    longDescription = ''
-      Stella is a multi-platform Atari 2600 VCS emulator released under the GNU
-      General Public License (GPL). Stella was originally developed for Linux by
-      Bradford W. Mott, and is currently maintained by Stephen Anthony. Since
-      its original release several people have joined the development team to
-      port Stella to other operating systems such as AcornOS, AmigaOS, DOS,
-      FreeBSD, IRIX, Linux, OS/2, MacOS, Unix, and Windows. The development team
-      is working hard to perfect the emulator and we hope you enjoy our effort.
-
-      As of its 3.5 release, Stella is officially donationware.
-    '';
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ AndersonTorres ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/st/stella/package.nix b/pkgs/by-name/st/stella/package.nix
new file mode 100644
index 000000000000..593845cca61c
--- /dev/null
+++ b/pkgs/by-name/st/stella/package.nix
@@ -0,0 +1,45 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, pkg-config
+, SDL2
+}:
+
+stdenv.mkDerivation rec {
+  pname = "stella";
+  version = "6.7";
+
+  src = fetchFromGitHub {
+    owner = "stella-emu";
+    repo = pname;
+    rev = version;
+    hash = "sha256-E8vbBbsVMOSY3iSSE+UCwBwmfHU7Efmre1cYlexVZ+E=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    SDL2
+  ];
+
+  meta = with lib;{
+    homepage = "https://stella-emu.github.io/";
+    description = "An open-source Atari 2600 VCS emulator";
+    longDescription = ''
+      Stella is a multi-platform Atari 2600 VCS emulator released under the GNU
+      General Public License (GPL). Stella was originally developed for Linux by
+      Bradford W. Mott, and is currently maintained by Stephen Anthony. Since
+      its original release several people have joined the development team to
+      port Stella to other operating systems such as AcornOS, AmigaOS, DOS,
+      FreeBSD, IRIX, Linux, OS/2, MacOS, Unix, and Windows. The development team
+      is working hard to perfect the emulator and we hope you enjoy our effort.
+
+      As of its 3.5 release, Stella is officially donationware.
+    '';
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ AndersonTorres ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f228f7fb96e9..5a595e8b22fd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2848,8 +2848,6 @@ with pkgs;
     withGtk = true;
   };
 
-  stella = callPackage ../applications/emulators/stella { };
-
   tamatool = callPackage ../applications/emulators/tamatool { };
 
   termtekst = callPackage ../applications/emulators/termtekst { };
