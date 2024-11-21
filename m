From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/24] kjv: move to by-name
Date: Thu, 21 Nov 2024 07:28:18 +0000
Message-ID: <357786.patch.c50f3f14fb92@nixpkgs.nixlore.dev>
In-Reply-To: <357786@nixpkgs.nixlore.dev>
References: <357786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357786/commits/c50f3f14fb92e7de4fd0f4991fede78f0da1d522
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/kjv/default.nix        | 41 -------------------
 .../misc/kjv/lukesmithxyz-kjv.nix             | 30 --------------
 pkgs/by-name/kj/kjv/lukesmithxyz-kjv.nix      | 30 ++++++++++++++
 pkgs/by-name/kj/kjv/package.nix               | 41 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 -
 5 files changed, 71 insertions(+), 72 deletions(-)
 delete mode 100644 pkgs/applications/misc/kjv/default.nix
 delete mode 100644 pkgs/applications/misc/kjv/lukesmithxyz-kjv.nix
 create mode 100644 pkgs/by-name/kj/kjv/lukesmithxyz-kjv.nix
 create mode 100644 pkgs/by-name/kj/kjv/package.nix

diff --git a/pkgs/applications/misc/kjv/default.nix b/pkgs/applications/misc/kjv/default.nix
deleted file mode 100644
index 6408168d6783..000000000000
--- a/pkgs/applications/misc/kjv/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, fetchpatch, readline }:
-
-let
-  patchPrefix = "https://web.archive.org/web/20220422205751/https://github.com/samuelgrf/kjv/commit/";
-
-  add-apocrypha = fetchpatch {
-    url = patchPrefix + "0856fa0d37b45de0d6b47d163b5ea9a0b7f2c061.patch";
-    sha256 = "1jkajdg4wvpbbwc5mn37i4c8nfis4z0pv5rl7gqs0laj0gpj7jn8";
-  };
-
-  add-install-target = fetchpatch {
-    url = patchPrefix + "50a83256ee45430fb06b7aea1945dd91c6813bc3.patch";
-    sha256 = "0bv9yma67jdj496a6vn6y007c9gwjpg3rzld1i9m9y9xmlzq4yzv";
-  };
-in
-
-stdenv.mkDerivation {
-  pname = "kjv";
-  version = "unstable-2021-03-11";
-
-  src = fetchFromGitHub {
-    owner = "bontibon";
-    repo = "kjv";
-    rev = "108595dcbb9bb12d40e0309f029b6fb3ccd81309";
-    hash = "sha256-Z6myd9Xn23pYizG+IZVDrP988pYU06QIcpqXtWTcPiw=";
-  };
-
-  patches = [ add-apocrypha add-install-target ];
-
-  buildInputs = [ readline ];
-
-  makeFlags = [ "PREFIX=${placeholder "out"}" ];
-
-  meta = with lib; {
-    description = "Bible, King James Version";
-    homepage = "https://github.com/bontibon/kjv";
-    license = licenses.unlicense;
-    maintainers = with maintainers; [ jtobin cafkafk ];
-    mainProgram = "kjv";
-  };
-}
diff --git a/pkgs/applications/misc/kjv/lukesmithxyz-kjv.nix b/pkgs/applications/misc/kjv/lukesmithxyz-kjv.nix
deleted file mode 100644
index 27a1a9050284..000000000000
--- a/pkgs/applications/misc/kjv/lukesmithxyz-kjv.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ lib
-, gawk
-, stdenv
-, fetchFromGitHub
-}:
-
-stdenv.mkDerivation rec {
-  pname = "lukesmithxyz-bible-kjv";
-  version = "unstable-2022-06-01";
-
-  src = fetchFromGitHub {
-    owner = "lukesmithxyz";
-    repo = "kjv";
-    rev = "1b675c0396806a2a3d134c51fd11d9fed8ea3dc5";
-    hash = "sha256-ii5SGZmO99VYbKdebfEbN3rL7LLSSQ0jm5mGqX2G3o0=";
-  };
-
-  buildInputs = [ gawk ];
-
-  makeFlags = [ "PREFIX=$(out)" ];
-
-  meta = with lib; {
-    description = "Read the Word of God from your terminal + Apocrypha";
-    mainProgram = "kjv";
-    homepage = "https://lukesmith.xyz/articles/command-line-bibles";
-    license = licenses.unlicense;
-    platforms = platforms.unix;
-    maintainers = [ maintainers.wesleyjrz ];
-  };
-}
diff --git a/pkgs/by-name/kj/kjv/lukesmithxyz-kjv.nix b/pkgs/by-name/kj/kjv/lukesmithxyz-kjv.nix
new file mode 100644
index 000000000000..27a1a9050284
--- /dev/null
+++ b/pkgs/by-name/kj/kjv/lukesmithxyz-kjv.nix
@@ -0,0 +1,30 @@
+{ lib
+, gawk
+, stdenv
+, fetchFromGitHub
+}:
+
+stdenv.mkDerivation rec {
+  pname = "lukesmithxyz-bible-kjv";
+  version = "unstable-2022-06-01";
+
+  src = fetchFromGitHub {
+    owner = "lukesmithxyz";
+    repo = "kjv";
+    rev = "1b675c0396806a2a3d134c51fd11d9fed8ea3dc5";
+    hash = "sha256-ii5SGZmO99VYbKdebfEbN3rL7LLSSQ0jm5mGqX2G3o0=";
+  };
+
+  buildInputs = [ gawk ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  meta = with lib; {
+    description = "Read the Word of God from your terminal + Apocrypha";
+    mainProgram = "kjv";
+    homepage = "https://lukesmith.xyz/articles/command-line-bibles";
+    license = licenses.unlicense;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.wesleyjrz ];
+  };
+}
diff --git a/pkgs/by-name/kj/kjv/package.nix b/pkgs/by-name/kj/kjv/package.nix
new file mode 100644
index 000000000000..6408168d6783
--- /dev/null
+++ b/pkgs/by-name/kj/kjv/package.nix
@@ -0,0 +1,41 @@
+{ lib, stdenv, fetchFromGitHub, fetchpatch, readline }:
+
+let
+  patchPrefix = "https://web.archive.org/web/20220422205751/https://github.com/samuelgrf/kjv/commit/";
+
+  add-apocrypha = fetchpatch {
+    url = patchPrefix + "0856fa0d37b45de0d6b47d163b5ea9a0b7f2c061.patch";
+    sha256 = "1jkajdg4wvpbbwc5mn37i4c8nfis4z0pv5rl7gqs0laj0gpj7jn8";
+  };
+
+  add-install-target = fetchpatch {
+    url = patchPrefix + "50a83256ee45430fb06b7aea1945dd91c6813bc3.patch";
+    sha256 = "0bv9yma67jdj496a6vn6y007c9gwjpg3rzld1i9m9y9xmlzq4yzv";
+  };
+in
+
+stdenv.mkDerivation {
+  pname = "kjv";
+  version = "unstable-2021-03-11";
+
+  src = fetchFromGitHub {
+    owner = "bontibon";
+    repo = "kjv";
+    rev = "108595dcbb9bb12d40e0309f029b6fb3ccd81309";
+    hash = "sha256-Z6myd9Xn23pYizG+IZVDrP988pYU06QIcpqXtWTcPiw=";
+  };
+
+  patches = [ add-apocrypha add-install-target ];
+
+  buildInputs = [ readline ];
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  meta = with lib; {
+    description = "Bible, King James Version";
+    homepage = "https://github.com/bontibon/kjv";
+    license = licenses.unlicense;
+    maintainers = with maintainers; [ jtobin cafkafk ];
+    mainProgram = "kjv";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 335de509fdff..3eb77751f4fe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1941,7 +1941,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Carbon Cocoa;
   };
 
-  kjv = callPackage ../applications/misc/kjv { };
 
   lukesmithxyz-bible-kjv = callPackage ../applications/misc/kjv/lukesmithxyz-kjv.nix { };
 
