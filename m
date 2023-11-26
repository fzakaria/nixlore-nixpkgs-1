From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] apt: move config and state dir out of Nix store
Date: Sun, 26 Nov 2023 10:24:06 +0000
Message-ID: <270095.patch.196ed20e5549@nixpkgs.nixlore.dev>
In-Reply-To: <270095@nixpkgs.nixlore.dev>
References: <270095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270095/commits/196ed20e5549b8e0a4aedeee85c0b66326b2368a
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ap/apt/dont-install-outside.patch | 21 +++++++++++++++++++
 pkgs/by-name/ap/apt/package.nix               | 10 +++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ap/apt/dont-install-outside.patch

diff --git a/pkgs/by-name/ap/apt/dont-install-outside.patch b/pkgs/by-name/ap/apt/dont-install-outside.patch
new file mode 100644
index 000000000000..56cbf389da3e
--- /dev/null
+++ b/pkgs/by-name/ap/apt/dont-install-outside.patch
@@ -0,0 +1,21 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 62182cddf..024a0e0bc 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -262,16 +262,3 @@ if(TARGET update-po AND TARGET update-po4a)
+ add_dependencies(update-po update-po4a)
+ endif()
+ 
+-# Create our directories.
+-install_empty_directories(
+-  ${CONF_DIR}/apt.conf.d
+-  ${CONF_DIR}/auth.conf.d
+-  ${CONF_DIR}/preferences.d
+-  ${CONF_DIR}/sources.list.d
+-  ${CONF_DIR}/trusted.gpg.d
+-  ${CACHE_DIR}/archives/partial
+-  ${STATE_DIR}/lists/partial
+-  ${STATE_DIR}/mirrors/partial
+-  ${STATE_DIR}/periodic
+-  ${LOG_DIR}
+-)
diff --git a/pkgs/by-name/ap/apt/package.nix b/pkgs/by-name/ap/apt/package.nix
index 0078e2dcecd9..ad851e80d628 100644
--- a/pkgs/by-name/ap/apt/package.nix
+++ b/pkgs/by-name/ap/apt/package.nix
@@ -77,7 +77,17 @@ stdenv.mkDerivation (finalAttrs: {
     gettext
   ];
 
+  patches = [
+    # We must specify the config and state dir outside of Nix store to be
+    # writable by apt. However, this has the side effect of CMake trying to create
+    # folder structure during install phase in those places.
+    ./dont-install-outside.patch
+  ];
+
   cmakeFlags = [
+    # apt cannot work when those 2 are set to Nix's readonly store
+    (lib.cmakeOptionType "filepath" "CMAKE_INSTALL_SYSCONFDIR" "/etc")
+    (lib.cmakeOptionType "filepath" "CMAKE_INSTALL_LOCALSTATEDIR" "/var")
     (lib.cmakeOptionType "filepath" "BERKELEY_INCLUDE_DIRS" "${lib.getDev db}/include")
     (lib.cmakeOptionType "filepath" "DOCBOOK_XSL""${docbook_xsl}/share/xml/docbook-xsl")
     (lib.cmakeOptionType "filepath" "GNUTLS_INCLUDE_DIR" "${lib.getDev gnutls}/include")
