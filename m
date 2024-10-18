From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] epic: move to by-name
Date: Fri, 18 Oct 2024 13:09:01 +0000
Message-ID: <349535.patch.1b2eb552be10@nixpkgs.nixlore.dev>
In-Reply-To: <349535@nixpkgs.nixlore.dev>
References: <349535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349535/commits/1b2eb552be105468da2ab4fb542034599bcc9bf3
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/irc/epic5/default.nix          | 60 -------------------
 pkgs/by-name/ep/epic5/package.nix             | 60 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 60 insertions(+), 62 deletions(-)
 delete mode 100644 pkgs/applications/networking/irc/epic5/default.nix
 create mode 100644 pkgs/by-name/ep/epic5/package.nix

diff --git a/pkgs/applications/networking/irc/epic5/default.nix b/pkgs/applications/networking/irc/epic5/default.nix
deleted file mode 100644
index 349ae8c0c834..000000000000
--- a/pkgs/applications/networking/irc/epic5/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  openssl,
-  ncurses,
-  libiconv,
-  tcl,
-  coreutils,
-  fetchpatch,
-  libxcrypt,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "epic5";
-  version = "2.0.1";
-
-  src = fetchurl {
-    url = "http://ftp.epicsol.org/pub/epic/EPIC5-PRODUCTION/${pname}-${version}.tar.xz";
-    sha256 = "1ap73d5f4vccxjaaq249zh981z85106vvqmxfm4plvy76b40y9jm";
-  };
-
-  # Darwin needs libiconv, tcl; while Linux build don't
-  buildInputs =
-    [
-      openssl
-      ncurses
-      libxcrypt
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      libiconv
-      tcl
-    ];
-
-  patches = [
-    (fetchpatch {
-      url = "https://sources.debian.net/data/main/e/epic5/2.0.1-1/debian/patches/openssl-1.1.patch";
-      sha256 = "03bpsyv1sr5icajs2qkdvv8nnn6rz6yvvj7pgiq8gz9sbp6siyfv";
-    })
-  ];
-
-  configureFlags = [
-    "--disable-debug"
-    "--with-ipv6"
-  ];
-
-  postConfigure = ''
-    substituteInPlace bsdinstall \
-      --replace /bin/cp ${coreutils}/bin/cp \
-      --replace /bin/rm ${coreutils}/bin/rm \
-      --replace /bin/chmod ${coreutils}/bin/chmod \
-  '';
-
-  meta = with lib; {
-    homepage = "http://epicsol.org";
-    description = "IRC client that offers a great ircII interface";
-    license = licenses.bsd3;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/by-name/ep/epic5/package.nix b/pkgs/by-name/ep/epic5/package.nix
new file mode 100644
index 000000000000..349ae8c0c834
--- /dev/null
+++ b/pkgs/by-name/ep/epic5/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  openssl,
+  ncurses,
+  libiconv,
+  tcl,
+  coreutils,
+  fetchpatch,
+  libxcrypt,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "epic5";
+  version = "2.0.1";
+
+  src = fetchurl {
+    url = "http://ftp.epicsol.org/pub/epic/EPIC5-PRODUCTION/${pname}-${version}.tar.xz";
+    sha256 = "1ap73d5f4vccxjaaq249zh981z85106vvqmxfm4plvy76b40y9jm";
+  };
+
+  # Darwin needs libiconv, tcl; while Linux build don't
+  buildInputs =
+    [
+      openssl
+      ncurses
+      libxcrypt
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      libiconv
+      tcl
+    ];
+
+  patches = [
+    (fetchpatch {
+      url = "https://sources.debian.net/data/main/e/epic5/2.0.1-1/debian/patches/openssl-1.1.patch";
+      sha256 = "03bpsyv1sr5icajs2qkdvv8nnn6rz6yvvj7pgiq8gz9sbp6siyfv";
+    })
+  ];
+
+  configureFlags = [
+    "--disable-debug"
+    "--with-ipv6"
+  ];
+
+  postConfigure = ''
+    substituteInPlace bsdinstall \
+      --replace /bin/cp ${coreutils}/bin/cp \
+      --replace /bin/rm ${coreutils}/bin/rm \
+      --replace /bin/chmod ${coreutils}/bin/chmod \
+  '';
+
+  meta = with lib; {
+    homepage = "http://epicsol.org";
+    description = "IRC client that offers a great ircII interface";
+    license = licenses.bsd3;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 982de17fe824..c5a4fba39e3c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28879,8 +28879,6 @@ with pkgs;
 
   ephemeral = callPackage ../applications/networking/browsers/ephemeral { };
 
-  epic5 = callPackage ../applications/networking/irc/epic5 { };
-
   epick = callPackage ../applications/graphics/epick {
     inherit (darwin.apple_sdk.frameworks) AppKit;
   };
