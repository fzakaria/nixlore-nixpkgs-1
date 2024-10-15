From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mbuffer: 20240929 -> 20241007
Date: Tue, 15 Oct 2024 15:54:56 +0000
Message-ID: <348816.patch.e5acd64a3080@nixpkgs.nixlore.dev>
In-Reply-To: <348816@nixpkgs.nixlore.dev>
References: <348816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348816/commits/e5acd64a308021dd8b0a846c5e580a61d67bf321
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Move to pkgs/by-name
- Add maintainer
- Split man output
---
 pkgs/by-name/mb/mbuffer/package.nix | 35 +++++++++++++++++++++++++++++
 pkgs/tools/misc/mbuffer/default.nix | 34 ----------------------------
 pkgs/top-level/all-packages.nix     |  2 --
 3 files changed, 35 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/by-name/mb/mbuffer/package.nix
 delete mode 100644 pkgs/tools/misc/mbuffer/default.nix

diff --git a/pkgs/by-name/mb/mbuffer/package.nix b/pkgs/by-name/mb/mbuffer/package.nix
new file mode 100644
index 000000000000..c86ac98fd4b1
--- /dev/null
+++ b/pkgs/by-name/mb/mbuffer/package.nix
@@ -0,0 +1,35 @@
+{ lib
+, stdenv
+, fetchurl
+, openssl
+, which
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mbuffer";
+  version = "20241007";
+  outputs = [ "out" "man" ];
+
+  src = fetchurl {
+    url = "http://www.maier-komor.de/software/mbuffer/mbuffer-${finalAttrs.version}.tgz";
+    sha256 = "sha256-nXNjAQtO9FsWRva19QJ7SbtqIJxQL7hOKBx713HVa+0=";
+  };
+
+  buildInputs = [
+    openssl
+  ];
+  nativeBuildInputs = [
+    which
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description  = "Tool for buffering data streams with a large set of unique features";
+    homepage = "https://www.maier-komor.de/mbuffer.html";
+    license = lib.licenses.gpl3Only;
+    maintainers = with  lib.maintainers; [ ehmry ];
+    platforms = lib.platforms.linux; # Maybe other non-darwin Unix
+    mainProgram = "mbuffer";
+  };
+})
diff --git a/pkgs/tools/misc/mbuffer/default.nix b/pkgs/tools/misc/mbuffer/default.nix
deleted file mode 100644
index 28cd8d7ba995..000000000000
--- a/pkgs/tools/misc/mbuffer/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, openssl
-, which
-}:
-
-stdenv.mkDerivation rec {
-  pname = "mbuffer";
-  version = "20240929";
-
-  src = fetchurl {
-    url = "http://www.maier-komor.de/software/mbuffer/mbuffer-${version}.tgz";
-    sha256 = "sha256-77bG3j4kWdI5h3TN1E7Apua4jEEy7eQ9PV4vbBjZpqc=";
-  };
-
-  buildInputs = [
-    openssl
-  ];
-  nativeBuildInputs = [
-    which
-  ];
-
-  doCheck = true;
-
-  meta = with lib; {
-    description  = "Tool for buffering data streams with a large set of unique features";
-    homepage = "https://www.maier-komor.de/mbuffer.html";
-    license = licenses.gpl3Only;
-    maintainers = [ ];
-    platforms = platforms.linux; # Maybe other non-darwin Unix
-    mainProgram = "mbuffer";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a0b24c7f13ef..b27e9d06dfe9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9956,8 +9956,6 @@ with pkgs;
 
   mb2md = callPackage ../tools/text/mb2md { };
 
-  mbuffer = callPackage ../tools/misc/mbuffer { };
-
   mecab =
     let
       mecab-nodic = callPackage ../tools/text/mecab/nodic.nix { };
