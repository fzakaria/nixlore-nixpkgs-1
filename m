From: "devhell" <devhell@mailfresser.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libstrophe: 0.12.3 -> 0.13.1
Date: Sat, 23 Mar 2024 13:45:36 +0000
Message-ID: <298364.patch.8458fcf73afb@nixpkgs.nixlore.dev>
In-Reply-To: <298364@nixpkgs.nixlore.dev>
References: <298364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298364/commits/8458fcf73afb0e26c748607be3fdba21d6924937
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also move to by-name structure.
---
 pkgs/by-name/li/libstrophe/package.nix        | 44 +++++++++++++++++++
 .../libraries/libstrophe/default.nix          | 43 ------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 44 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/by-name/li/libstrophe/package.nix
 delete mode 100644 pkgs/development/libraries/libstrophe/default.nix

diff --git a/pkgs/by-name/li/libstrophe/package.nix b/pkgs/by-name/li/libstrophe/package.nix
new file mode 100644
index 000000000000..128ab75ad120
--- /dev/null
+++ b/pkgs/by-name/li/libstrophe/package.nix
@@ -0,0 +1,44 @@
+{ lib, stdenv
+, fetchFromGitHub
+, autoreconfHook
+, libtool
+, openssl
+, expat
+, pkg-config
+, check
+, zlib
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libstrophe";
+  version = "0.13.1";
+
+  src = fetchFromGitHub {
+    owner = "strophe";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-JMuvWspgXs+1dVWoo6kJVaf6cVvYj8lhyyu4ZILKeOg==";
+  };
+
+  nativeBuildInputs = [ autoreconfHook pkg-config ];
+  buildInputs = [ openssl expat libtool check zlib ];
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
