From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] abcmidi: move to pkgs/by-name
Date: Mon, 12 Aug 2024 14:35:48 +0000
Message-ID: <334153.patch.fe02238662d0@nixpkgs.nixlore.dev>
In-Reply-To: <334153@nixpkgs.nixlore.dev>
References: <334153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334153/commits/fe02238662d096ba468174f07cb8c8ae8fe437e4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ab/abcmidi/package.nix  | 20 ++++++++++++++++++++
 pkgs/tools/audio/abcmidi/default.nix | 20 --------------------
 pkgs/top-level/all-packages.nix      |  2 --
 3 files changed, 20 insertions(+), 22 deletions(-)
 create mode 100644 pkgs/by-name/ab/abcmidi/package.nix
 delete mode 100644 pkgs/tools/audio/abcmidi/default.nix

diff --git a/pkgs/by-name/ab/abcmidi/package.nix b/pkgs/by-name/ab/abcmidi/package.nix
new file mode 100644
index 000000000000..0637ea5da7f3
--- /dev/null
+++ b/pkgs/by-name/ab/abcmidi/package.nix
@@ -0,0 +1,20 @@
+{ lib, stdenv, fetchzip }:
+
+stdenv.mkDerivation rec {
+  pname = "abcMIDI";
+  version = "2024.08.11";
+
+  src = fetchzip {
+    url = "https://ifdo.ca/~seymour/runabc/${pname}-${version}.zip";
+    hash = "sha256-ljRwRSF6Odv99ej8mmMjtf9NE0du7TtAypkw7W9TEYU=";
+  };
+
+  meta = with lib; {
+    homepage = "https://abc.sourceforge.net/abcMIDI/";
+    downloadPage = "https://ifdo.ca/~seymour/runabc/top.html";
+    license = licenses.gpl2Plus;
+    description = "Utilities for converting between abc and MIDI";
+    platforms = platforms.unix;
+    maintainers = [ maintainers.dotlambda ];
+  };
+}
diff --git a/pkgs/tools/audio/abcmidi/default.nix b/pkgs/tools/audio/abcmidi/default.nix
deleted file mode 100644
index 0637ea5da7f3..000000000000
--- a/pkgs/tools/audio/abcmidi/default.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-{ lib, stdenv, fetchzip }:
-
-stdenv.mkDerivation rec {
-  pname = "abcMIDI";
-  version = "2024.08.11";
-
-  src = fetchzip {
-    url = "https://ifdo.ca/~seymour/runabc/${pname}-${version}.zip";
-    hash = "sha256-ljRwRSF6Odv99ej8mmMjtf9NE0du7TtAypkw7W9TEYU=";
-  };
-
-  meta = with lib; {
-    homepage = "https://abc.sourceforge.net/abcMIDI/";
-    downloadPage = "https://ifdo.ca/~seymour/runabc/top.html";
-    license = licenses.gpl2Plus;
-    description = "Utilities for converting between abc and MIDI";
-    platforms = platforms.unix;
-    maintainers = [ maintainers.dotlambda ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2a8e717d4047..aabe21d6682a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1476,8 +1476,6 @@ with pkgs;
 
   abcm2ps = callPackage ../tools/audio/abcm2ps { };
 
-  abcmidi = callPackage ../tools/audio/abcmidi { };
-
   abduco = callPackage ../tools/misc/abduco { };
 
   acct = callPackage ../tools/system/acct { };
