From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] retroshare: split into retroshare-service and retroshare-gui
Date: Mon, 08 Jan 2024 02:09:32 +0000
Message-ID: <279489.patch.144a379f6133@nixpkgs.nixlore.dev>
In-Reply-To: <279489@nixpkgs.nixlore.dev>
References: <279489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279489/commits/144a379f613306cdb30b560bca1374fdb193aaec
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/p2p/retroshare/common.nix      | 21 +++++
 .../networking/p2p/retroshare/default.nix     | 58 -------------
 .../p2p/retroshare/fix-webui-path.patch       | 13 +++
 .../networking/p2p/retroshare/gui.nix         | 83 +++++++++++++++++++
 .../networking/p2p/retroshare/service.nix     | 69 +++++++++++++++
 pkgs/top-level/aliases.nix                    |  3 +-
 pkgs/top-level/all-packages.nix               |  3 +-
 7 files changed, 190 insertions(+), 60 deletions(-)
 create mode 100644 pkgs/applications/networking/p2p/retroshare/common.nix
 delete mode 100644 pkgs/applications/networking/p2p/retroshare/default.nix
 create mode 100644 pkgs/applications/networking/p2p/retroshare/fix-webui-path.patch
 create mode 100644 pkgs/applications/networking/p2p/retroshare/gui.nix
 create mode 100644 pkgs/applications/networking/p2p/retroshare/service.nix

diff --git a/pkgs/applications/networking/p2p/retroshare/common.nix b/pkgs/applications/networking/p2p/retroshare/common.nix
new file mode 100644
index 000000000000..f49205293375
--- /dev/null
+++ b/pkgs/applications/networking/p2p/retroshare/common.nix
@@ -0,0 +1,21 @@
+{ lib, fetchFromGitHub }:
+
+rec {
+  version = "0.6.7.2";
+
+  src = fetchFromGitHub {
+    owner = "RetroShare";
+    repo = "RetroShare";
+    rev = "v${version}";
+    sha256 = "sha256-1A1YvOWIiWlP1JPUTg5Z/lxVGCBv4tCPf5sZdPogitU=";
+    fetchSubmodules = true;
+  };
+
+  RSVersionFlags = [
+    # These values are normally found from the .git folder
+    "DRS_MAJOR_VERSION=${lib.versions.major version}"
+    "RS_MINOR_VERSION=${lib.versions.minor version}"
+    "RS_MINI_VERSION=${lib.versions.patch version}"
+    "RS_EXTRA_VERSION=.2"
+  ];
+}
diff --git a/pkgs/applications/networking/p2p/retroshare/default.nix b/pkgs/applications/networking/p2p/retroshare/default.nix
deleted file mode 100644
index 40ae3239a732..000000000000
--- a/pkgs/applications/networking/p2p/retroshare/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{ lib, mkDerivation, fetchFromGitHub, qmake, cmake, pkg-config, miniupnpc, bzip2
-, speex, libmicrohttpd, libxml2, libxslt, sqlcipher, rapidjson, libXScrnSaver
-, qtbase, qtx11extras, qtmultimedia, libgnome-keyring3
-}:
-
-mkDerivation rec {
-  pname = "retroshare";
-  version = "0.6.7.2";
-
-  src = fetchFromGitHub {
-    owner = "RetroShare";
-    repo = "RetroShare";
-    rev = "v${version}";
-    sha256 = "sha256-1A1YvOWIiWlP1JPUTg5Z/lxVGCBv4tCPf5sZdPogitU=";
-    fetchSubmodules = true;
-  };
-
-  patches = [
-    # The build normally tries to get git sub-modules during build
-    # but we already have them checked out
-    ./no-submodules.patch
-  ];
-
-  nativeBuildInputs = [ pkg-config qmake cmake ];
-  buildInputs = [
-    speex miniupnpc qtmultimedia qtx11extras qtbase libgnome-keyring3
-    bzip2 libXScrnSaver libxml2 libxslt sqlcipher libmicrohttpd rapidjson
-  ];
-
-  qmakeFlags = [
-    # LIBSAM3 does not compile, so i2p support is broken
-    # https://github.com/RetroShare/RetroShare/issues/2811 might be related
-    "CONFIG+=no_rs_sam3"
-    "CONFIG+=no_rs_sam3_libsam3"
-
-    # Upnp library autodetection doesn't work
-    "RS_UPNP_LIB=miniupnpc"
-
-    # These values are normally found from the .git folder
-    "RS_MAJOR_VERSION=${lib.versions.major version}"
-    "RS_MINOR_VERSION=${lib.versions.minor version}"
-    "RS_MINI_VERSION=${lib.versions.patch version}"
-    "RS_EXTRA_VERSION=.2"
-  ];
-
-  postInstall = ''
-    # BT DHT bootstrap
-    cp libbitdht/src/bitdht/bdboot.txt $out/share/retroshare
-  '';
-
-  meta = with lib; {
-    description = "Decentralized peer to peer chat application.";
-    homepage = "https://retroshare.cc/";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ StijnDW ];
-  };
-}
diff --git a/pkgs/applications/networking/p2p/retroshare/fix-webui-path.patch b/pkgs/applications/networking/p2p/retroshare/fix-webui-path.patch
new file mode 100644
index 000000000000..4ee1a938de61
--- /dev/null
+++ b/pkgs/applications/networking/p2p/retroshare/fix-webui-path.patch
@@ -0,0 +1,13 @@
+diff --git a/retroshare-service/CMakeLists.txt b/retroshare-service/CMakeLists.txt
+index c756072..40fb17d 100644
+--- a/retroshare-service/CMakeLists.txt
++++ b/retroshare-service/CMakeLists.txt
+@@ -141,7 +141,7 @@ if(RS_SERVICE_TERMINAL_LOGIN)
+ endif(RS_SERVICE_TERMINAL_LOGIN)
+ 
+ if(RS_WEBUI)
+-	set(RS_WEBUI_DEVEL_DIR "${CMAKE_CURRENT_SOURCE_DIR}/../webui/")
++	set(RS_WEBUI_DEVEL_DIR "${CMAKE_CURRENT_SOURCE_DIR}/../retroshare-webui/")
+ 	if(EXISTS "${RS_WEBUI_DEVEL_DIR}/CMakeLists.txt" )
+ 		message(
+ 			STATUS
diff --git a/pkgs/applications/networking/p2p/retroshare/gui.nix b/pkgs/applications/networking/p2p/retroshare/gui.nix
new file mode 100644
index 000000000000..75d0475707fe
--- /dev/null
+++ b/pkgs/applications/networking/p2p/retroshare/gui.nix
@@ -0,0 +1,83 @@
+{ lib
+, mkDerivation
+, callPackage
+, cmake
+, qmake
+, doxygen
+, pkg-config
+, bzip2
+, libXScrnSaver
+, libzip
+, miniupnpc
+, openssl
+, qtx11extras
+, qtmultimedia
+, rapidjson
+, sqlcipher
+, xapian
+, friendServer ? false # Mostly a standalone program requiring tor
+}:
+let
+  common = callPackage ./common.nix { };
+in
+mkDerivation rec {
+  pname = "retroshare-gui";
+
+  inherit (common) version src;
+
+  patches = [
+    # The build normally tries to get git sub-modules during build
+    # but we already have them checked out
+    ./no-submodules.patch
+  ];
+
+  nativeBuildInputs = [ pkg-config qmake cmake doxygen ];
+  buildInputs = [
+    bzip2
+    libXScrnSaver
+    libzip
+    miniupnpc
+    openssl
+    qtmultimedia
+    qtx11extras
+    rapidjson
+    sqlcipher
+    xapian
+  ];
+
+  qmakeFlags = common.RSVersionFlags ++ [
+    # LIBSAM3 does not compile, so i2p support is broken
+    # https://github.com/RetroShare/RetroShare/issues/2811 might be related
+    "CONFIG+=no_rs_sam3"
+    "CONFIG+=no_rs_sam3_libsam3"
+
+    "CONFIG-=debug"
+    "CONFIG+=release"
+
+    # Enable ipv6 support
+    "CONFIG+=ipv6"
+
+    # Embedded friendserver
+    "CONFIG+=rs_efs"
+
+    # Webui
+    "CONFIG+=rs_webui"
+    "CONFIG+=rs_jsonapi"
+
+        # This is a separate program better built with cmake
+    "CONFIG+=no_retroshare_service"
+
+    # Upnp library autodetection doesn't work
+    "RS_UPNP_LIB=miniupnpc"
+  ] ++ lib.optionals (!friendServer) [
+    "CONFIG+=no_retroshare_friendserver"
+  ];
+
+  meta = with lib; {
+    description = "Decentralized peer to peer chat application.";
+    homepage = "https://retroshare.cc/";
+    license = licenses.agpl3Only;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ StijnDW dandellion ];
+  };
+}
diff --git a/pkgs/applications/networking/p2p/retroshare/service.nix b/pkgs/applications/networking/p2p/retroshare/service.nix
new file mode 100644
index 000000000000..ef9598f7694e
--- /dev/null
+++ b/pkgs/applications/networking/p2p/retroshare/service.nix
@@ -0,0 +1,69 @@
+{ lib
+, stdenv
+, callPackage
+, cmake
+, doxygen
+, git
+, pkg-config
+, python3
+, bzip2
+, libzip
+, miniupnpc
+, openssl
+, rapidjson
+, sqlcipher
+, xapian
+, enableWebUI ? true
+}:
+let
+  common = callPackage ./common.nix { };
+in
+stdenv.mkDerivation rec {
+  pname = "retroshare-service";
+
+  inherit (common) version src;
+
+  patches = [
+    ./fix-webui-path.patch
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    doxygen
+    git
+    pkg-config
+    python3
+  ];
+
+  buildInputs = [
+    bzip2
+    libzip
+    miniupnpc
+    openssl
+    rapidjson
+    sqlcipher
+    xapian
+  ];
+
+  preConfigure = ''
+    patchShebangs retroshare-webui/webui-src/make-src/build.sh
+    cd retroshare-service
+  '';
+
+  cmakeFlags = builtins.map (fl: "-D" + fl) common.RSVersionFlags
+  ++ [
+    "-DRS_FORUM_DEEP_INDEX=ON"
+  ] ++ lib.optionals enableWebUI [
+    "-DRS_JSON_API=ON"
+    "-DRS_SERVICE_TERMINAL_WEBUI_PASSWORD=ON"
+    "-DRS_WEBUI=ON"
+  ];
+
+  meta = with lib; {
+    description = "Headless retroshare node";
+    homepage = "https://retroshare.cc/";
+    license = licenses.agpl3Only;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ StijnDW dandellion];
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 53478e4a968f..f868e748b6bf 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -845,7 +845,8 @@ mapAliases ({
   rccl = throw "'rccl' has been replaced with 'rocmPackages.rccl'"; # Added 2023-10-08
   rdc = throw "'rdc' has been replaced with 'rocmPackages.rdc'"; # Added 2023-10-08
   redpanda = redpanda-client; # Added 2023-10-14
-  retroshare06 = retroshare;
+  retroshare = retroshare-gui; # Added 2024-01-07
+  retroshare06 = throw "'retroshare06' has been replaced with 'retroshare-gui'"; # Converted to throw 2024-01-07
   rigsofrods = rigsofrods-bin; # Added 2023-03-22
   ring-daemon = jami-daemon; # Added 2021-10-26
   rockbox_utility = rockbox-utility; # Added 2022-03-17
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a7a4474b608f..7cf40fd94121 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35042,7 +35042,8 @@ with pkgs;
 
   restique = libsForQt5.callPackage ../applications/backup/restique { };
 
-  retroshare = libsForQt5.callPackage ../applications/networking/p2p/retroshare { };
+  retroshare-gui = libsForQt5.callPackage ../applications/networking/p2p/retroshare/gui.nix { };
+  retroshare-service = callPackage ../applications/networking/p2p/retroshare/service.nix { };
 
   revanced-cli = callPackage ../applications/misc/revanced-cli { };
 
