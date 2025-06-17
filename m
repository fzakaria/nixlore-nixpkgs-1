From: "Sophie Taylor (spacekitteh)" <sophie@spacekitteh.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openthread-border-router: init at main@2025-06-09
Date: Tue, 17 Jun 2025 04:59:22 +0000
Message-ID: <417435.patch.5b7f9958a9d0@nixpkgs.nixlore.dev>
In-Reply-To: <417435@nixpkgs.nixlore.dev>
References: <417435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417435/commits/5b7f9958a9d0750929e1a9364ffdbebc049bd5b4
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../otbr-fix-vendored.patch                   | 121 ++++++++++++++++
 .../op/openthread-border-router/package.nix   | 136 ++++++++++++++++++
 2 files changed, 257 insertions(+)
 create mode 100644 pkgs/by-name/op/openthread-border-router/otbr-fix-vendored.patch
 create mode 100644 pkgs/by-name/op/openthread-border-router/package.nix

diff --git a/pkgs/by-name/op/openthread-border-router/otbr-fix-vendored.patch b/pkgs/by-name/op/openthread-border-router/otbr-fix-vendored.patch
new file mode 100644
index 000000000000..8952365bbde3
--- /dev/null
+++ b/pkgs/by-name/op/openthread-border-router/otbr-fix-vendored.patch
@@ -0,0 +1,121 @@
+diff --git a/third_party/CMakeLists.txt b/third_party/CMakeLists.txt
+index 8e8aaf77a23..da54fe56adf 100644
+--- a/third_party/CMakeLists.txt
++++ b/third_party/CMakeLists.txt
+@@ -20,15 +20,11 @@
+ #  ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE
+ #  LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
+ #  CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
+ #  SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
+ #  INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
+ #  CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
+ #  ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE
+ #  POSSIBILITY OF SUCH DAMAGE.
+ #
+ 
+ add_subdirectory(openthread)
+-if(OTBR_REST)
+-    add_subdirectory(cJSON)
+-    add_subdirectory(http-parser)
+-endif()
+
+diff --git a/src/rest/json.cpp b/src/rest/json.cpp
+index 943e0ee45d1..3367c4bce0b 100644
+--- a/src/rest/json.cpp
++++ b/src/rest/json.cpp
+@@ -25,21 +25,21 @@
+  *  ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE
+  *  POSSIBILITY OF SUCH DAMAGE.
+  */
+ 
+ #include "rest/json.hpp"
+ #include <sstream>
+ 
+ #include "common/code_utils.hpp"
+ 
+ extern "C" {
+-#include <cJSON.h>
++#include <cjson/cJSON.h>
+ }
+ 
+ #ifndef BITS_PER_BYTE
+ #define BITS_PER_BYTE 8
+ #endif
+ 
+ namespace otbr {
+ namespace rest {
+
+
+diff --git a/src/web/web-service/frontend/CMakeLists.txt b/src/web/web-service/frontend/CMakeLists.txt
+index a6cced2f54f..8887985f358 100644
+--- a/src/web/web-service/frontend/CMakeLists.txt
++++ b/src/web/web-service/frontend/CMakeLists.txt
+@@ -20,39 +20,37 @@
+ #  LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
+ #  CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
+ #  SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
+ #  INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
+ #  CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
+ #  ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE
+ #  POSSIBILITY OF SUCH DAMAGE.
+ #
+ 
+ set(NPM_CSS_DEPENDENCIES
+-    ${CMAKE_CURRENT_BINARY_DIR}/node_modules/angular-material/angular-material.min.css
+-    ${CMAKE_CURRENT_BINARY_DIR}/node_modules/material-design-lite/material.min.css
++    ${CMAKE_SOURCE_DIR}/node_modules/angular-material/angular-material.min.css
++    ${CMAKE_SOURCE_DIR}/node_modules/material-design-lite/material.min.css
+ )
+ set(NPM_JS_DEPENDENCIES
+-    ${CMAKE_CURRENT_BINARY_DIR}/node_modules/angular-animate/angular-animate.min.js
+-    ${CMAKE_CURRENT_BINARY_DIR}/node_modules/angular-aria/angular-aria.min.js
+-    ${CMAKE_CURRENT_BINARY_DIR}/node_modules/angular-material/angular-material.min.js
+-    ${CMAKE_CURRENT_BINARY_DIR}/node_modules/angular-messages/angular-messages.min.js
+-    ${CMAKE_CURRENT_BINARY_DIR}/node_modules/angular/angular.min.js
+-    ${CMAKE_CURRENT_BINARY_DIR}/node_modules/d3/d3.min.js
+-    ${CMAKE_CURRENT_BINARY_DIR}/node_modules/material-design-lite/material.min.js
++    ${CMAKE_SOURCE_DIR}/node_modules/angular-animate/angular-animate.min.js
++    ${CMAKE_SOURCE_DIR}/node_modules/angular-aria/angular-aria.min.js
++    ${CMAKE_SOURCE_DIR}/node_modules/angular-material/angular-material.min.js
++    ${CMAKE_SOURCE_DIR}/node_modules/angular-messages/angular-messages.min.js
++    ${CMAKE_SOURCE_DIR}/node_modules/angular/angular.min.js
++    ${CMAKE_SOURCE_DIR}/node_modules/d3/d3.min.js
++    ${CMAKE_SOURCE_DIR}/node_modules/material-design-lite/material.min.js
+ )
+ 
+ add_custom_target(otbr-web-frontend
+     DEPENDS ${NPM_CSS_DEPENDENCIES} ${NPM_JS_DEPENDENCIES})
+ 
+ add_custom_command(OUTPUT ${NPM_CSS_DEPENDENCIES} ${NPM_JS_DEPENDENCIES}
+-    COMMAND cp ${CMAKE_CURRENT_SOURCE_DIR}/package.json .
+-    COMMAND npm install
+     DEPENDS package.json)
+ 
+ install(FILES index.html join.dialog.html
+     DESTINATION ${OTBR_WEB_DATADIR}/frontend)
+ 
+ install(DIRECTORY res
+     DESTINATION ${OTBR_WEB_DATADIR}/frontend)
+ 
+ install(FILES ${NPM_JS_DEPENDENCIES}
+     DESTINATION ${OTBR_WEB_DATADIR}/frontend/res/js)
+
+diff --git a/tools/CMakeLists.txt b/tools/CMakeLists.txt
+index 5e8451afdb0..e9901dbd76e 100644
+--- a/tools/CMakeLists.txt
++++ b/tools/CMakeLists.txt
+@@ -42,10 +42,13 @@ add_executable(steering-data
+ target_link_libraries(steering-data PRIVATE
+     otbr-config
+     otbr-common
+     otbr-utils
+     mbedtls
+ )
+ 
+ if ($ENV{REFERENCE_DEVICE})
+     add_subdirectory(reference_device)
+ endif()
++
++install(TARGETS pskc
++    DESTINATION bin)
+
diff --git a/pkgs/by-name/op/openthread-border-router/package.nix b/pkgs/by-name/op/openthread-border-router/package.nix
new file mode 100644
index 000000000000..2e066aeb777f
--- /dev/null
+++ b/pkgs/by-name/op/openthread-border-router/package.nix
@@ -0,0 +1,136 @@
+{
+  lib,
+  stdenv,
+  nixosTests,
+  nix-update-script,
+  buildNpmPackage,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  pkg-config,
+  avahi,
+  cjson,
+  jsoncpp,
+  http-parser,
+  libnetfilter_queue,
+  libnfnetlink,
+  systemd,
+  cpputest,
+  gtest,
+  boost,
+  dbus,
+  protobuf,
+  dhcpcd,
+  nodePackages,
+  settingsPath ? "/var/lib/thread",
+  ...
+}:
+
+buildNpmPackage rec {
+  pname = "openthread-border-router";
+  version = "20250618";
+  npmDepsHash = "sha256-7UVfPICyIbHEClpr3p7eDR46OUzS8mVf6P7phnDpVLk=";
+  src = fetchFromGitHub {
+    owner = "openthread";
+    repo = "ot-br-posix";
+    rev = "dcc621476f2586cf4f7a3e2aa93b6db498ac33d3";
+    hash = "sha256-KoXqm8POKVIzgTH36gXghJ4sryc0jBxQdERVnINKozI=";
+    fetchSubmodules = true;
+  };
+  patches = [ ./otbr-fix-vendored.patch ];
+  postPatch = ''
+    rm -rf third_party/{cJSON,http-parser}
+    cp src/web/web-service/frontend/package-lock.json .
+    cp src/web/web-service/frontend/package.json .
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    protobuf
+  ];
+  cmakeFlags = [
+    "-DCMAKE_CXX_STANDARD=20"
+
+    "-DINSTALL_SYSTEMD_UNIT=OFF"
+    "-DOT_POSIX_SETTINGS_PATH=\"${settingsPath}\""
+    "-DOT_CHANNEL_MANAGER=ON"
+    #   "-DOT_CHANNEL_MANAGER_CSL=1"
+    #   "-DOT_CSL_RECEIVER=1"
+    #   "-DOT_WAKEUP_COORDINATOR=1"
+    "-DOT_CHANNEL_MONITOR=ON"
+    "-DOT_DNS_CLIENT=ON"
+    "-DOT_DNSSD_SERVER=ON"
+    "-DOT_DNSSD_DISCOVERY_PROXY=ON"
+    
+    "-DOT_PLATFORM_DNSSD=ON"
+    "-DOT_TREL=ON"
+    #    "-DOT_TREL_MANAGE_DNSSD=ON"
+    "-DOT_DNS_UPSTREAM_QUERY=ON"
+    "-DOTBR_BORDER_ROUTING=ON"
+    "-DOTBR_BACKBONE_ROUTER=ON"
+
+    "-DOTBR_DUA_ROUTING=ON"
+    "-DOTBR_FEATURE_FLAGS=ON"
+    "-DOTBR_REST=ON"
+    
+    "-DOTBR_OPENWRT=OFF"
+    "-DOTBR_DHCP6_PD=ON"
+    #   "-DOTBR_NAT64=1"
+    "-DOTBR_WEB=ON"
+    "-DOTBR_TREL=ON"
+    "-DOTBR_DNSSD_PLAT=ON"
+    "-DOTBR_DHCP6_PD=ON"
+    "-DOTBR_DNS_UPSTREAM_QUERY=ON"
+    "-DOTBR_DNSSD_DISCOVERY_PROXY=ON"
+    "-DOTBR_SRP_SERVER_AUTO_ENABLE=ON"
+    "-DOTBR_SRP_ADVERTISING_PROXY=ON"
+    "-DOTBR_TELEMETRY_DATA_API=ON"
+    "-DOTBR_DBUS=ON"
+    "-DOTBR_POWER_CALIBRATION=ON"
+    "-DOTBR_LINK_METRICS_TELEMETRY=ON"
+    "-DOTBR_FEATURE_FLAGS=ON"
+    "-DGTest_DIR=${gtest.dev}/lib/cmake/GTest"
+
+  ];
+
+  buildInputs = [
+    avahi
+    (boost.override {
+      enableShared = false;
+      enabledStatic = true;
+    })
+    protobuf
+    http-parser
+    cjson
+    jsoncpp
+    systemd
+    dbus
+    nodePackages.nodejs
+    libnetfilter_queue
+    libnfnetlink
+    dhcpcd
+  ];
+
+  # greps /var/log/syslog in the build sandbox
+  doCheck = false;
+
+  nativeCheckInputs = [ cpputest gtest.dev ];
+  passthru = {
+    # updateScript = nix-update-script {
+    #   extraArgs = [
+    #     "--version=branch=main"
+    #     "--test"
+    #   ];
+    # };
+  };
+  meta = {
+    description = "OpenThread Border Router, a Thread border router for POSIX-based platforms";
+    homepage = "https://github.com/openthread/ot-br-posix";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ spacekitteh ];
+    mainProgram = "ot-br-posix";
+    platforms = lib.platforms.all;
+  };
+}
