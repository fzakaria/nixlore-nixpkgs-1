From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scitoken-cpp -> scitokens-cpp
Date: Mon, 12 Feb 2024 21:10:50 +0000
Message-ID: <288390.patch.49a4e4a2c215@nixpkgs.nixlore.dev>
In-Reply-To: <288390@nixpkgs.nixlore.dev>
References: <288390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288390/commits/49a4e4a2c2150131928701ef044b8c002cc1c10e
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/htcondor/package.nix      |  4 +--
 pkgs/by-name/sc/scitoken-cpp/package.nix  | 32 -----------------------
 pkgs/by-name/sc/scitokens-cpp/package.nix | 32 +++++++++++++++++++++++
 pkgs/top-level/aliases.nix                |  1 +
 4 files changed, 35 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/by-name/sc/scitoken-cpp/package.nix
 create mode 100644 pkgs/by-name/sc/scitokens-cpp/package.nix

diff --git a/pkgs/by-name/ht/htcondor/package.nix b/pkgs/by-name/ht/htcondor/package.nix
index f8dec4143667..4f400d1f009e 100644
--- a/pkgs/by-name/ht/htcondor/package.nix
+++ b/pkgs/by-name/ht/htcondor/package.nix
@@ -14,7 +14,7 @@
 , munge
 , voms
 , perl
-, scitoken-cpp
+, scitokens-cpp
 , openssl
 }:
 
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
     munge
     voms
     perl
-    scitoken-cpp
+    scitokens-cpp
   ];
 
 
diff --git a/pkgs/by-name/sc/scitoken-cpp/package.nix b/pkgs/by-name/sc/scitoken-cpp/package.nix
deleted file mode 100644
index f66c99900fb8..000000000000
--- a/pkgs/by-name/sc/scitoken-cpp/package.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, cmake, pkg-config, libuuid, curl, sqlite, openssl }:
-
-stdenv.mkDerivation rec {
-  pname = "scitoken-cpp";
-  version = "1.1.0";
-
-  src = fetchFromGitHub {
-    owner = "scitokens";
-    repo = "scitokens-cpp";
-
-    rev = "v1.1.0";
-    hash = "sha256-g97Ah5Oob0iOvMQegpG/AACLZCW37kA0RpSIcKOyQnE=";
-  };
-
-  nativeBuildInputs = [ cmake pkg-config ];
-  buildInputs = [
-    libuuid
-    openssl
-    curl
-    sqlite
-  ];
-
-
-  meta = with lib; {
-    homepage = "https://github.com/scitokens/scitokens-cpp/";
-    description =
-      "A C++ implementation of the SciTokens library with a C library interface";
-    platforms = platforms.linux;
-    license = licenses.asl20;
-    maintainers = with maintainers; [ evey ];
-  };
-}
diff --git a/pkgs/by-name/sc/scitokens-cpp/package.nix b/pkgs/by-name/sc/scitokens-cpp/package.nix
new file mode 100644
index 000000000000..0bc01d16cf72
--- /dev/null
+++ b/pkgs/by-name/sc/scitokens-cpp/package.nix
@@ -0,0 +1,32 @@
+{ lib, stdenv, fetchFromGitHub, cmake, pkg-config, libuuid, curl, sqlite, openssl }:
+
+stdenv.mkDerivation rec {
+  pname = "scitokens-cpp";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "scitokens";
+    repo = "scitokens-cpp";
+
+    rev = "v1.1.0";
+    hash = "sha256-g97Ah5Oob0iOvMQegpG/AACLZCW37kA0RpSIcKOyQnE=";
+  };
+
+  nativeBuildInputs = [ cmake pkg-config ];
+  buildInputs = [
+    libuuid
+    openssl
+    curl
+    sqlite
+  ];
+
+
+  meta = with lib; {
+    homepage = "https://github.com/scitokens/scitokens-cpp/";
+    description =
+      "A C++ implementation of the SciTokens library with a C library interface";
+    platforms = platforms.linux;
+    license = licenses.asl20;
+    maintainers = with maintainers; [ evey ];
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d94efa53ea09..eeaf485a951f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -978,6 +978,7 @@ mapAliases ({
     https://github.com/SchildiChat/schildichat-desktop/issues/215''; # Added 2023-12-05
   schildichat-desktop = schildichat-web;
   schildichat-desktop-wayland = schildichat-web;
+  scitoken-cpp = scitokens-cpp; # Added 2024-02-12
   sdlmame = throw "'sdlmame' has been renamed to/replaced by 'mame'"; # Converted to throw 2023-09-10
   searx = throw "'searx' has been removed as it is unmaintained. Please switch to searxng"; # Added 2023-10-03
   session-desktop-appimage = session-desktop;
