From: "Mathieu Rene" <mathieu.rene@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] openthread-border-router: init at unstable-2024-07-26
Date: Sun, 04 Aug 2024 17:03:52 +0000
Message-ID: <332296.patch.6e13f0566e7d@nixpkgs.nixlore.dev>
In-Reply-To: <332296@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296/commits/6e13f0566e7d605b46445e7f88b9f96bcf5a7fbe
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dont-install-systemd-units.patch          |  14 ++
 .../dont-use-boost-static-libs.patch          |  12 ++
 .../firewall-script.patch                     |  17 +++
 .../op/openthread-border-router/package.nix   | 129 ++++++++++++++++++
 4 files changed, 172 insertions(+)
 create mode 100644 pkgs/by-name/op/openthread-border-router/dont-install-systemd-units.patch
 create mode 100644 pkgs/by-name/op/openthread-border-router/dont-use-boost-static-libs.patch
 create mode 100644 pkgs/by-name/op/openthread-border-router/firewall-script.patch
 create mode 100644 pkgs/by-name/op/openthread-border-router/package.nix

diff --git a/pkgs/by-name/op/openthread-border-router/dont-install-systemd-units.patch b/pkgs/by-name/op/openthread-border-router/dont-install-systemd-units.patch
new file mode 100644
index 000000000000..f700081e9f23
--- /dev/null
+++ b/pkgs/by-name/op/openthread-border-router/dont-install-systemd-units.patch
@@ -0,0 +1,14 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index d31b2096b1..5d2dec8049 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -104,9 +104,6 @@ include(GNUInstallDirs)
+ 
+ pkg_check_modules(SYSTEMD systemd)
+ 
+-if(SYSTEMD_FOUND)
+-    pkg_get_variable(OTBR_SYSTEMD_UNIT_DIR systemd systemdsystemunitdir)
+-endif()
+ 
+ 
+ add_subdirectory(third_party EXCLUDE_FROM_ALL)
diff --git a/pkgs/by-name/op/openthread-border-router/dont-use-boost-static-libs.patch b/pkgs/by-name/op/openthread-border-router/dont-use-boost-static-libs.patch
new file mode 100644
index 000000000000..a7d40a0b69d1
--- /dev/null
+++ b/pkgs/by-name/op/openthread-border-router/dont-use-boost-static-libs.patch
@@ -0,0 +1,12 @@
+diff --git a/src/web/CMakeLists.txt b/src/web/CMakeLists.txt
+index 37ba68ffcf..3706061de5 100644
+--- a/src/web/CMakeLists.txt
++++ b/src/web/CMakeLists.txt
+@@ -27,7 +27,6 @@
+ #
+ 
+ pkg_check_modules(JSONCPP jsoncpp REQUIRED)
+-set(Boost_USE_STATIC_LIBS ON)
+ set(Boost_USE_MULTITHREADED ON)
+ set(Boost_USE_STATIC_RUNTIME OFF)
+ find_package(Boost REQUIRED COMPONENTS filesystem system)
diff --git a/pkgs/by-name/op/openthread-border-router/firewall-script.patch b/pkgs/by-name/op/openthread-border-router/firewall-script.patch
new file mode 100644
index 000000000000..24cde2d2ff99
--- /dev/null
+++ b/pkgs/by-name/op/openthread-border-router/firewall-script.patch
@@ -0,0 +1,17 @@
+diff --git a/script/otbr-firewall b/script/otbr-firewall
+index 52cef42dd0b..75840f8ae12 100644
+--- a/script/otbr-firewall
++++ b/script/otbr-firewall
+@@ -38,12 +38,8 @@
+ # Description:       This service sets up firewall for OTBR.
+ ### END INIT INFO
+ 
+-THREAD_IF="wpan0"
+ OTBR_FORWARD_INGRESS_CHAIN="OTBR_FORWARD_INGRESS"
+ 
+-. /lib/lsb/init-functions
+-. /lib/init/vars.sh
+-
+ set -euxo pipefail
+ 
+ ipset_destroy_if_exist()
diff --git a/pkgs/by-name/op/openthread-border-router/package.nix b/pkgs/by-name/op/openthread-border-router/package.nix
new file mode 100644
index 000000000000..bd7cba6fa4d9
--- /dev/null
+++ b/pkgs/by-name/op/openthread-border-router/package.nix
@@ -0,0 +1,129 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  systemdLibs,
+  avahi,
+  protobuf,
+  jsoncpp,
+  boost,
+  libnetfilter_queue,
+  libnfnetlink,
+  nodejs,
+  buildNpmPackage,
+}:
+let
+  pname = "ot-br-posix";
+  version = "0-unstable-2024-10-18";
+
+  src = fetchFromGitHub {
+    owner = "openthread";
+    repo = "ot-br-posix";
+    rev = "76bfeef4e3e0242c235aa6bdf5480a0642883599";
+    hash = "sha256-VtekJD++PAse+yNmWzpO8lsyw0jnEsRFrzs/wK6VqqM=";
+    fetchSubmodules = true;
+  };
+
+  # hass-addons contains a few patches
+  hass-addons = fetchFromGitHub {
+    owner = "home-assistant";
+    repo = "addons";
+    rev = "583a62a69fa92ca8fdf9a2f298270a50bb3663a1";
+    hash = "sha256-u+lvU7mlJZqCCDIT4n7WnHyzAd0nZCh9Ddvqjs4SkHA=";
+  };
+
+  frontendModules = buildNpmPackage {
+    pname = "${pname}-frontend";
+    inherit version;
+    src = "${src}/src/web/web-service/frontend";
+    npmDepsHash = "sha256-7UVfPICyIbHEClpr3p7eDR46OUzS8mVf6P7phnDpVLk=";
+    dontNpmBuild = true;
+  };
+in
+stdenv.mkDerivation {
+  inherit pname version src;
+
+  # warning _FORTIFY_SOURCE requires compiling with optimization (-O)
+  env.NIX_CFLAGS_COMPILE = "-O";
+
+  patches = [
+    # Skip installing systemd units since it doesn't respect the installation prefix and attempts
+    # to install them at their final location
+    ./dont-install-systemd-units.patch
+    ./dont-use-boost-static-libs.patch
+    # Patch the firewall script so we can run it within the systemd start script
+    ./firewall-script.patch
+    "${hass-addons}/openthread_border_router/0002-rest-support-deleting-the-dataset.patch"
+  ];
+
+  postPatch = ''
+    pushd third_party/openthread/repo
+    patch -p1 -i "${hass-addons}/openthread_border_router/0001-channel-monitor-disable-by-default.patch"
+    popd
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    nodejs
+  ];
+
+  # Adding npmConfigHook and manually passing fetchNpmDeps was resulting in ENOTCACHED errors
+  postConfigure = ''
+    ln -sf ${frontendModules}/lib/node_modules/otbr-web/node_modules ./src/web/web-service/frontend/
+  '';
+
+  buildInputs = [
+    avahi
+    systemdLibs
+    protobuf
+    jsoncpp
+    boost
+    libnetfilter_queue
+    libnfnetlink
+  ];
+
+  postInstall = ''
+    mkdir -p $out/bin
+    echo "PWD: "$(pwd)
+    echo "SRC: ${src}"
+    cp ../script/otbr-firewall $out/bin/
+    chmod +x $out/bin/otbr-firewall
+  '';
+
+  cmakeFlags = [
+    # These defaults are from "examples/platforms/raspbian/default and script/_otbr
+    (lib.cmakeBool "BUILD_TESTING" false)
+    (lib.cmakeBool "OTBR_REST" true)
+
+    (lib.cmakeBool "OTBR_WEB" true)
+    (lib.cmakeBool "OTBR_NAT64" true)
+    (lib.cmakeBool "OTBR_BACKBONE_ROUTER" true)
+    (lib.cmakeBool "OTBR_BORDER_ROUTING" true)
+    (lib.cmakeBool "OTBR_DBUS" false)
+    (lib.cmakeBool "OTBR_TREL" true)
+
+    (lib.cmakeFeature "OTBR_VERSION" version)
+    (lib.cmakeBool "OTBR_DNSSD_DISCOVERY_PROXY" true)
+    (lib.cmakeBool "OTBR_SRP_ADVERTISING_PROXY" true)
+    (lib.cmakeBool "OTBR_DUA_ROUTING" true)
+    (lib.cmakeBool "OTBR_DNS_UPSTREAM_QUERY" true)
+
+    (lib.cmakeBool "OT_CHANNEL_MANAGER" true)
+    (lib.cmakeBool "OT_CHANNEL_MONITOR" true)
+
+    # Required by protobuf
+    (lib.cmakeFeature "CMAKE_CXX_STANDARD" "17")
+  ];
+
+  meta = {
+    description = "Thread border router for POSIX-based platforms";
+    homepage = "https://github.com/openthread/ot-br-posix";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ mrene ];
+    mainProgram = "ot-ctl";
+    platforms = lib.platforms.linux;
+  };
+}
