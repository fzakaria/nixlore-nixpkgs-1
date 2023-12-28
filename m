From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bluez-tools: migrate to by-name
Date: Thu, 28 Dec 2023 12:49:47 +0000
Message-ID: <277322.patch.8e8346dfc238@nixpkgs.nixlore.dev>
In-Reply-To: <277322@nixpkgs.nixlore.dev>
References: <277322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277322/commits/8e8346dfc238e395543ad2b0ac9e63b69459be0b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluez-tools/package.nix      | 26 ++++++++++++++++++++
 pkgs/tools/bluetooth/bluez-tools/default.nix | 26 --------------------
 pkgs/top-level/all-packages.nix              |  2 --
 3 files changed, 26 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/by-name/bl/bluez-tools/package.nix
 delete mode 100644 pkgs/tools/bluetooth/bluez-tools/default.nix

diff --git a/pkgs/by-name/bl/bluez-tools/package.nix b/pkgs/by-name/bl/bluez-tools/package.nix
new file mode 100644
index 000000000000..271daed01653
--- /dev/null
+++ b/pkgs/by-name/bl/bluez-tools/package.nix
@@ -0,0 +1,26 @@
+{ lib, stdenv, autoreconfHook, readline
+, fetchFromGitHub, glib, pkg-config }:
+
+stdenv.mkDerivation rec {
+  version = "unstable-2020-10-24";
+  pname = "bluez-tools";
+
+  src = fetchFromGitHub {
+    owner = "khvzak";
+    repo = "bluez-tools";
+    rev = "f65321736475429316f07ee94ec0deac8e46ec4a";
+    sha256 = "0xk39lz3hm8lcnb5fdbfz4ldbbq8gswg95vilzdwxzrglcr6xnqq";
+  };
+
+  nativeBuildInputs = [ pkg-config autoreconfHook ];
+
+  buildInputs = [ readline glib ];
+
+  meta = with lib; {
+    description = "Command line bluetooth manager for Bluez5";
+    license = licenses.gpl2;
+    maintainers = [ ];
+    platforms = platforms.unix;
+  };
+
+}
diff --git a/pkgs/tools/bluetooth/bluez-tools/default.nix b/pkgs/tools/bluetooth/bluez-tools/default.nix
deleted file mode 100644
index 271daed01653..000000000000
--- a/pkgs/tools/bluetooth/bluez-tools/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ lib, stdenv, autoreconfHook, readline
-, fetchFromGitHub, glib, pkg-config }:
-
-stdenv.mkDerivation rec {
-  version = "unstable-2020-10-24";
-  pname = "bluez-tools";
-
-  src = fetchFromGitHub {
-    owner = "khvzak";
-    repo = "bluez-tools";
-    rev = "f65321736475429316f07ee94ec0deac8e46ec4a";
-    sha256 = "0xk39lz3hm8lcnb5fdbfz4ldbbq8gswg95vilzdwxzrglcr6xnqq";
-  };
-
-  nativeBuildInputs = [ pkg-config autoreconfHook ];
-
-  buildInputs = [ readline glib ];
-
-  meta = with lib; {
-    description = "Command line bluetooth manager for Bluez5";
-    license = licenses.gpl2;
-    maintainers = [ ];
-    platforms = platforms.unix;
-  };
-
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 310c5e7d8af9..fb8c33afd2bd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4473,8 +4473,6 @@ with pkgs;
 
   bluez-alsa = callPackage ../tools/bluetooth/bluez-alsa { };
 
-  bluez-tools = callPackage ../tools/bluetooth/bluez-tools { };
-
   bmon = callPackage ../tools/misc/bmon { };
 
   boca = callPackage ../development/libraries/boca { };
