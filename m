From: "devhell" <devhell@mailfresser.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libstrophe: move to by-name structure
Date: Sat, 30 Mar 2024 17:05:09 +0000
Message-ID: <300275.patch.760688e21b2c@nixpkgs.nixlore.dev>
In-Reply-To: <300275@nixpkgs.nixlore.dev>
References: <300275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300275/commits/760688e21b2ccef160ec61f9003d9509de9726d1
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libstrophe/package.nix        | 43 +++++++++++++++++++
 .../libraries/libstrophe/default.nix          | 43 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 43 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/by-name/li/libstrophe/package.nix
 delete mode 100644 pkgs/development/libraries/libstrophe/default.nix

diff --git a/pkgs/by-name/li/libstrophe/package.nix b/pkgs/by-name/li/libstrophe/package.nix
new file mode 100644
index 000000000000..880d468cae05
--- /dev/null
+++ b/pkgs/by-name/li/libstrophe/package.nix
@@ -0,0 +1,43 @@
+{ lib, stdenv
+, fetchFromGitHub
+, autoreconfHook
+, libtool
+, openssl
+, expat
+, pkg-config
+, check
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libstrophe";
+  version = "0.12.3";
+
+  src = fetchFromGitHub {
+    owner = "strophe";
+    repo = pname;
+    rev = version;
+    sha256 = "EDgdKJ7wqUoThy0t1r39p2lbn64uvTDoIqNCzhpWnZ8=";
+  };
+
+  nativeBuildInputs = [ autoreconfHook pkg-config ];
+  buildInputs = [ openssl expat libtool check ];
+
+  dontDisableStatic = true;
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "A simple, lightweight C library for writing XMPP clients";
+    longDescription = ''
+      libstrophe is a lightweight XMPP client library written in C. It has
+      minimal dependencies and is configurable for various environments. It
+      runs well on both Linux, Unix, and Windows based platforms.
+    '';
+    homepage = "https://strophe.im/libstrophe/";
+    license = with licenses; [ gpl3Only mit ];
+    platforms = platforms.unix;
+    broken = stdenv.isDarwin;
+    maintainers = with maintainers; [ devhell flosse ];
+  };
+}
+
diff --git a/pkgs/development/libraries/libstrophe/default.nix b/pkgs/development/libraries/libstrophe/default.nix
deleted file mode 100644
index 880d468cae05..000000000000
--- a/pkgs/development/libraries/libstrophe/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{ lib, stdenv
-, fetchFromGitHub
-, autoreconfHook
-, libtool
-, openssl
-, expat
-, pkg-config
-, check
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libstrophe";
-  version = "0.12.3";
-
-  src = fetchFromGitHub {
-    owner = "strophe";
-    repo = pname;
-    rev = version;
-    sha256 = "EDgdKJ7wqUoThy0t1r39p2lbn64uvTDoIqNCzhpWnZ8=";
-  };
-
-  nativeBuildInputs = [ autoreconfHook pkg-config ];
-  buildInputs = [ openssl expat libtool check ];
-
-  dontDisableStatic = true;
-
-  doCheck = true;
-
-  meta = with lib; {
-    description = "A simple, lightweight C library for writing XMPP clients";
-    longDescription = ''
-      libstrophe is a lightweight XMPP client library written in C. It has
-      minimal dependencies and is configurable for various environments. It
-      runs well on both Linux, Unix, and Windows based platforms.
-    '';
-    homepage = "https://strophe.im/libstrophe/";
-    license = with licenses; [ gpl3Only mit ];
-    platforms = platforms.unix;
-    broken = stdenv.isDarwin;
-    maintainers = with maintainers; [ devhell flosse ];
-  };
-}
-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6893dcfabdc3..415831c5913c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23078,8 +23078,6 @@ with pkgs;
 
   libstroke = callPackage ../development/libraries/libstroke { };
 
-  libstrophe = callPackage ../development/libraries/libstrophe { };
-
   libspatialaudio = callPackage ../development/libraries/libspatialaudio { };
 
   libspatialindex = callPackage ../development/libraries/libspatialindex { };
