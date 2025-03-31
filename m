From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] [WIP] gz-sim: init at 9.0.0
Date: Mon, 31 Mar 2025 01:13:47 +0000
Message-ID: <394757.patch.41425252efbf@nixpkgs.nixlore.dev>
In-Reply-To: <394757@nixpkgs.nixlore.dev>
References: <394757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394757/commits/41425252efbf9fe490a950aaf4a9d88cfe9a3641
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gz/gz-sim/package.nix | 97 ++++++++++++++++++++++++++++++
 1 file changed, 97 insertions(+)
 create mode 100644 pkgs/by-name/gz/gz-sim/package.nix

diff --git a/pkgs/by-name/gz/gz-sim/package.nix b/pkgs/by-name/gz/gz-sim/package.nix
new file mode 100644
index 000000000000..267f63332895
--- /dev/null
+++ b/pkgs/by-name/gz/gz-sim/package.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  cmake,
+  gz-cmake,
+  gz-common,
+  gz-fuel-tools,
+  # gz-gui,
+  gz-math,
+  gz-msgs,
+  # gz-physics,
+  # gz-plugin,
+  # gz-rendoring,
+  # gz-sensors,
+  gz-tools,
+  # gz-transport,
+  gz-utils,
+  protobuf,
+# sdformat,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+  pname = "gz-sim";
+  version = "9.0.0";
+
+  src = fetchFromGitHub {
+    owner = "gazebosim";
+    repo = "gz-sim";
+    rev = "gz-sim${lib.head (lib.splitString "." finalAttrs.version)}_${finalAttrs.version}";
+    hash = "sha256-gsWKknqcTiJc4YHIkmg1YGItwHG1As2OUnpPBQIwqj8=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    gz-cmake
+    gz-common
+    gz-fuel-tools
+    # gz-gui,
+    gz-math
+    gz-msgs
+    # gz-physics
+    # gz-plugin
+    # gz-rendering
+    # gz-sensors
+    gz-tools
+    # gz-transport
+    gz-utils
+    protobuf
+    # sdformat
+  ];
+
+  strictDeps = true;
+
+  cmakeDefinitions = {
+    SKIP_PYBIND11 = true;
+  };
+
+  cmakeFlags =
+    # TODO(@ShamrockLee):
+    # Remove after a unified way to specify CMake definitions becomes available.
+    lib.mapAttrsToList (
+      n: v:
+      let
+        specifiedType = finalAttrs.cmakeDefinitionTypes.${n} or "";
+        type =
+          if specifiedType != "" then
+            specifiedType
+          else if lib.isBool v then
+            "bool"
+          else
+            "string";
+      in
+      if lib.toUpper type == "BOOL" then lib.cmakeBool n v else lib.cmakeOptionType type n v
+    ) finalAttrs.cmakeDefinitions;
+
+  doCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Gazebo, the open source robotics simulator";
+    homepage = "https://github.com/gazebosim/gz-sim";
+    changelog = "https://github.com/gazebosim/gz-sim/blob/${finalAttrs.src.rev}/Changelog.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ShamrockLee ];
+    mainProgram = "gz-sim";
+    platforms = lib.platforms.all;
+  };
+})
