From: "Mathieu Rene" <mathieu.rene@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] openthread-border-router: unstable-2024-07-26 -> unstable-2025-05-30
Date: Sun, 04 Aug 2024 17:03:55 +0000
Message-ID: <332296.patch.54885418ae59@nixpkgs.nixlore.dev>
In-Reply-To: <332296@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296/commits/54885418ae598147846017568b3d666bc8f8fbd5
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openthread-border-router.nix              |  5 ++-
 .../dont-install-systemd-units.patch          | 14 --------
 .../dont-use-boost-static-libs.patch          | 12 -------
 .../op/openthread-border-router/package.nix   | 36 ++++++-------------
 4 files changed, 12 insertions(+), 55 deletions(-)
 delete mode 100644 pkgs/by-name/op/openthread-border-router/dont-install-systemd-units.patch
 delete mode 100644 pkgs/by-name/op/openthread-border-router/dont-use-boost-static-libs.patch

diff --git a/nixos/modules/services/home-automation/openthread-border-router.nix b/nixos/modules/services/home-automation/openthread-border-router.nix
index 5acf01b772d2..52f332055e9a 100644
--- a/nixos/modules/services/home-automation/openthread-border-router.nix
+++ b/nixos/modules/services/home-automation/openthread-border-router.nix
@@ -144,7 +144,6 @@ in
     boot.kernel.sysctl = {
       "net.ipv4.conf.all.forwarding" = 1;
       "net.ipv6.conf.all.forwarding" = 1;
-      "net.ipv6.ip_forward" = 1;
 
       # Make sure we accept IPv6 router advertisements from the local network interface
       "net.ipv6.conf.${cfg.backboneInterface}.accept_ra" = 2;
@@ -168,8 +167,8 @@ in
       otbr-agent = {
         description = "OpenThread Border Router Agent";
         wantedBy = [ "multi-user.target" ];
-        requires = [ "dbus.socket" ];
-        after = [ "dbus.socket" ];
+        requires = [ "network-online.target" ];
+        after = [ "network-online.target" ];
         environment = {
           THREAD_IF = cfg.interfaceName;
         };
diff --git a/pkgs/by-name/op/openthread-border-router/dont-install-systemd-units.patch b/pkgs/by-name/op/openthread-border-router/dont-install-systemd-units.patch
deleted file mode 100644
index f700081e9f23..000000000000
--- a/pkgs/by-name/op/openthread-border-router/dont-install-systemd-units.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index d31b2096b1..5d2dec8049 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -104,9 +104,6 @@ include(GNUInstallDirs)
- 
- pkg_check_modules(SYSTEMD systemd)
- 
--if(SYSTEMD_FOUND)
--    pkg_get_variable(OTBR_SYSTEMD_UNIT_DIR systemd systemdsystemunitdir)
--endif()
- 
- 
- add_subdirectory(third_party EXCLUDE_FROM_ALL)
diff --git a/pkgs/by-name/op/openthread-border-router/dont-use-boost-static-libs.patch b/pkgs/by-name/op/openthread-border-router/dont-use-boost-static-libs.patch
deleted file mode 100644
index a7d40a0b69d1..000000000000
--- a/pkgs/by-name/op/openthread-border-router/dont-use-boost-static-libs.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/src/web/CMakeLists.txt b/src/web/CMakeLists.txt
-index 37ba68ffcf..3706061de5 100644
---- a/src/web/CMakeLists.txt
-+++ b/src/web/CMakeLists.txt
-@@ -27,7 +27,6 @@
- #
- 
- pkg_check_modules(JSONCPP jsoncpp REQUIRED)
--set(Boost_USE_STATIC_LIBS ON)
- set(Boost_USE_MULTITHREADED ON)
- set(Boost_USE_STATIC_RUNTIME OFF)
- find_package(Boost REQUIRED COMPONENTS filesystem system)
diff --git a/pkgs/by-name/op/openthread-border-router/package.nix b/pkgs/by-name/op/openthread-border-router/package.nix
index bd7cba6fa4d9..e72240448057 100644
--- a/pkgs/by-name/op/openthread-border-router/package.nix
+++ b/pkgs/by-name/op/openthread-border-router/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   systemdLibs,
   avahi,
+  dbus,
   protobuf,
   jsoncpp,
   boost,
@@ -16,24 +17,16 @@
 }:
 let
   pname = "ot-br-posix";
-  version = "0-unstable-2024-10-18";
+  version = "0-unstable-2025-05-30";
 
   src = fetchFromGitHub {
     owner = "openthread";
     repo = "ot-br-posix";
-    rev = "76bfeef4e3e0242c235aa6bdf5480a0642883599";
-    hash = "sha256-VtekJD++PAse+yNmWzpO8lsyw0jnEsRFrzs/wK6VqqM=";
+    rev = "387fef65d3f89901175f4d8bb7f6aa7a66cf94c0";
+    hash = "sha256-sEOUCx9G9/NSk/m6FpF9DXHQzHpX+VKRfnpgnF4mO7g=";
     fetchSubmodules = true;
   };
 
-  # hass-addons contains a few patches
-  hass-addons = fetchFromGitHub {
-    owner = "home-assistant";
-    repo = "addons";
-    rev = "583a62a69fa92ca8fdf9a2f298270a50bb3663a1";
-    hash = "sha256-u+lvU7mlJZqCCDIT4n7WnHyzAd0nZCh9Ddvqjs4SkHA=";
-  };
-
   frontendModules = buildNpmPackage {
     pname = "${pname}-frontend";
     inherit version;
@@ -49,21 +42,10 @@ stdenv.mkDerivation {
   env.NIX_CFLAGS_COMPILE = "-O";
 
   patches = [
-    # Skip installing systemd units since it doesn't respect the installation prefix and attempts
-    # to install them at their final location
-    ./dont-install-systemd-units.patch
-    ./dont-use-boost-static-libs.patch
     # Patch the firewall script so we can run it within the systemd start script
     ./firewall-script.patch
-    "${hass-addons}/openthread_border_router/0002-rest-support-deleting-the-dataset.patch"
   ];
 
-  postPatch = ''
-    pushd third_party/openthread/repo
-    patch -p1 -i "${hass-addons}/openthread_border_router/0001-channel-monitor-disable-by-default.patch"
-    popd
-  '';
-
   nativeBuildInputs = [
     pkg-config
     cmake
@@ -83,26 +65,28 @@ stdenv.mkDerivation {
     boost
     libnetfilter_queue
     libnfnetlink
+    dbus
   ];
 
   postInstall = ''
     mkdir -p $out/bin
-    echo "PWD: "$(pwd)
-    echo "SRC: ${src}"
     cp ../script/otbr-firewall $out/bin/
     chmod +x $out/bin/otbr-firewall
   '';
 
   cmakeFlags = [
-    # These defaults are from "examples/platforms/raspbian/default and script/_otbr
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
+
     (lib.cmakeBool "BUILD_TESTING" false)
+    (lib.cmakeBool "INSTALL_SYSTEMD_UNIT" false)
+    (lib.cmakeBool "Boost_USE_STATIC_LIBS" false)
     (lib.cmakeBool "OTBR_REST" true)
 
     (lib.cmakeBool "OTBR_WEB" true)
     (lib.cmakeBool "OTBR_NAT64" true)
     (lib.cmakeBool "OTBR_BACKBONE_ROUTER" true)
     (lib.cmakeBool "OTBR_BORDER_ROUTING" true)
-    (lib.cmakeBool "OTBR_DBUS" false)
+    (lib.cmakeBool "OTBR_DBUS" true)
     (lib.cmakeBool "OTBR_TREL" true)
 
     (lib.cmakeFeature "OTBR_VERSION" version)
