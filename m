From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] gz-fuel-tools: init at 10.0.0
Date: Mon, 31 Mar 2025 01:13:46 +0000
Message-ID: <394757.patch.5a5380e8cf3a@nixpkgs.nixlore.dev>
In-Reply-To: <394757@nixpkgs.nixlore.dev>
References: <394757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394757/commits/5a5380e8cf3a85cf82a583da2c22c908e9e45957
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gz/gz-fuel-tools/package.nix | 78 +++++++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/gz/gz-fuel-tools/package.nix

diff --git a/pkgs/by-name/gz/gz-fuel-tools/package.nix b/pkgs/by-name/gz/gz-fuel-tools/package.nix
new file mode 100644
index 000000000000..3b862fc11dc1
--- /dev/null
+++ b/pkgs/by-name/gz/gz-fuel-tools/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  cmake,
+  pkg-config,
+  curl,
+  gz-cmake,
+  gz-common,
+  gz-math,
+  gz-msgs,
+  gz-tools,
+  gz-utils,
+  jsoncpp,
+  libuuid,
+  libyaml,
+  libzip,
+  protobuf,
+  python3,
+  spdlog,
+  tinyxml-2,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gz-fuel-tools";
+  version = "10.0.0";
+
+  src = fetchFromGitHub {
+    owner = "gazebosim";
+    repo = "gz-fuel-tools";
+    rev = "gz-fuel-tools${lib.head (lib.splitString "." finalAttrs.version)}_${finalAttrs.version}";
+    hash = "sha256-9WskZnci7D09aW32lzmdtlhRBM+hcmhG6iNgf3OC1js=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+
+    # For standard CMake module FindPackageHandleStandardArgs.cmake
+    python3
+  ];
+
+  buildInputs = [
+    curl
+    gz-cmake
+    gz-common
+    gz-math
+    gz-msgs
+    gz-tools
+    gz-utils
+    jsoncpp
+    libyaml
+    libzip
+    protobuf
+    tinyxml-2
+
+    # For gz-common6-targets.cmake provided by gz-common
+    libuuid
+    spdlog
+  ];
+
+  strictDeps = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Client library and command line tools for interacting with Gazebo Fuel servers";
+    homepage = "https://github.com/gazebosim/gz-fuel-tools";
+    changelog = "https://github.com/gazebosim/gz-fuel-tools/blob/${finalAttrs.src.rev}/Changelog.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ShamrockLee ];
+    mainProgram = "gz-fuel-tools";
+    platforms = lib.platforms.all;
+  };
+})
