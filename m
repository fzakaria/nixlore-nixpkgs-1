From: "Petr Hodina" <petr.hodina@luxonis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ws-protocol: init at 1.4.0
Date: Tue, 25 Mar 2025 09:44:06 +0000
Message-ID: <393027.patch.e197d380de40@nixpkgs.nixlore.dev>
In-Reply-To: <393027@nixpkgs.nixlore.dev>
References: <393027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393027/commits/e197d380de40c34e5710e3c0b6ea7579b5a53e00
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ws/ws-protocol/package.nix | 70 +++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/ws/ws-protocol/package.nix

diff --git a/pkgs/by-name/ws/ws-protocol/package.nix b/pkgs/by-name/ws/ws-protocol/package.nix
new file mode 100644
index 000000000000..a256103d963e
--- /dev/null
+++ b/pkgs/by-name/ws/ws-protocol/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  pkg-config,
+  boost186,
+  libwebsockets,
+  nlohmann_json,
+  websocketpp,
+  openssl,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ws-protocol";
+  version = "1.4.0";
+
+  src = fetchFromGitHub {
+    owner = "foxglove";
+    repo = "ws-protocol";
+    tag = "releases/cpp/v${finalAttrs.version}";
+    hash = "sha256-JMCwxShOOv1PSrlKiPGtsCgKJVR+7ds9otKrlPHfIio=";
+  };
+
+  patches = [
+    # Install cmake and pkg-config files to out
+    (fetchpatch {
+      url = "https://github.com/foxglove/ws-protocol/commit/2d44d39f1a7156b9e19cd9e283e891e1908042e1.patch";
+      hash = "sha256-y61o6HHzPLesUm2aJB7RC0GuuUJyU9AQ2V3DHQntlkQ=";
+    })
+    # Missing libraries for Darwin
+    (fetchpatch {
+      url = "https://github.com/foxglove/ws-protocol/commit/336b3eaffd2369b255e3e66cfebaca3655e7c085.patch";
+      hash = "sha256-Y4V8B6+rt+e27U7LH5/j46u7L1Je3tSdaeG1Ui53b6A=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    boost186
+    libwebsockets
+    websocketpp
+    nlohmann_json
+    openssl
+    zlib
+  ];
+
+  # NOTE: Switch back once the patches are merged
+  # sourceRoot = "${finalAttrs.src.name}/cpp/foxglove-websocket";
+
+  postPatch = ''
+    cd cpp/foxglove-websocket
+  '';
+
+  cmakeFlags = [ (lib.cmakeBool "BUILD_SHARED_LIBS" true) ];
+
+  meta = {
+    description = "WebSocket protocol implementation";
+    homepage = "https://github.com/foxglove/ws-protocol";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ phodina ];
+  };
+})
