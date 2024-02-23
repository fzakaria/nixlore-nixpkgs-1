From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] telescope: migrate to by-name
Date: Fri, 23 Feb 2024 19:17:54 +0000
Message-ID: <290955.patch.62d5a05922e1@nixpkgs.nixlore.dev>
In-Reply-To: <290955@nixpkgs.nixlore.dev>
References: <290955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290955/commits/62d5a05922e1d017a555a8c34a16502ac5a2122e
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/telescope/default.nix | 55 -------------------
 pkgs/by-name/te/telescope/package.nix         | 55 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 55 insertions(+), 57 deletions(-)
 delete mode 100644 pkgs/applications/networking/browsers/telescope/default.nix
 create mode 100644 pkgs/by-name/te/telescope/package.nix

diff --git a/pkgs/applications/networking/browsers/telescope/default.nix b/pkgs/applications/networking/browsers/telescope/default.nix
deleted file mode 100644
index 610a93ce84cc..000000000000
--- a/pkgs/applications/networking/browsers/telescope/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, pkg-config
-, bison
-, libevent
-, libgrapheme
-, libressl
-, ncurses
-, autoreconfHook
-, buildPackages
-, memstreamHook
-}:
-
-stdenv.mkDerivation rec {
-  pname = "telescope";
-  version = "0.9";
-
-  src = fetchFromGitHub {
-    owner = "omar-polo";
-    repo = pname;
-    rev = version;
-    hash = "sha256-eGntAAaKSwusm3e0zDXZmV9D5uX/uThPvQ5OjPNsxZ8=";
-  };
-
-  postPatch = ''
-    # Remove bundled libraries
-    rm -r libgrapheme
-  '';
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    bison
-  ];
-
-  buildInputs = [
-    libevent
-    libgrapheme
-    libressl
-    ncurses
-  ] ++ lib.optional stdenv.isDarwin memstreamHook;
-
-  configureFlags = [
-    "HOSTCC=${buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}cc"
-  ];
-
-  meta = with lib; {
-    description = "Telescope is a w3m-like browser for Gemini";
-    homepage = "https://telescope.omarpolo.com/";
-    license = licenses.isc;
-    maintainers = with maintainers; [ heph2 ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/te/telescope/package.nix b/pkgs/by-name/te/telescope/package.nix
new file mode 100644
index 000000000000..610a93ce84cc
--- /dev/null
+++ b/pkgs/by-name/te/telescope/package.nix
@@ -0,0 +1,55 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, pkg-config
+, bison
+, libevent
+, libgrapheme
+, libressl
+, ncurses
+, autoreconfHook
+, buildPackages
+, memstreamHook
+}:
+
+stdenv.mkDerivation rec {
+  pname = "telescope";
+  version = "0.9";
+
+  src = fetchFromGitHub {
+    owner = "omar-polo";
+    repo = pname;
+    rev = version;
+    hash = "sha256-eGntAAaKSwusm3e0zDXZmV9D5uX/uThPvQ5OjPNsxZ8=";
+  };
+
+  postPatch = ''
+    # Remove bundled libraries
+    rm -r libgrapheme
+  '';
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    bison
+  ];
+
+  buildInputs = [
+    libevent
+    libgrapheme
+    libressl
+    ncurses
+  ] ++ lib.optional stdenv.isDarwin memstreamHook;
+
+  configureFlags = [
+    "HOSTCC=${buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}cc"
+  ];
+
+  meta = with lib; {
+    description = "Telescope is a w3m-like browser for Gemini";
+    homepage = "https://telescope.omarpolo.com/";
+    license = licenses.isc;
+    maintainers = with maintainers; [ heph2 ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac288e4d8f77..d1e742b11285 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13764,8 +13764,6 @@ with pkgs;
 
   teler = callPackage ../tools/security/teler { };
 
-  telescope = callPackage ../applications/networking/browsers/telescope { };
-
   termcolor = callPackage ../development/libraries/termcolor { };
 
   termscp = callPackage ../tools/networking/termscp {
