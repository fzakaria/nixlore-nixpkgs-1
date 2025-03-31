From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] gz-tools: init at 2.0.2
Date: Mon, 31 Mar 2025 01:13:44 +0000
Message-ID: <394757.patch.4374e3c604fc@nixpkgs.nixlore.dev>
In-Reply-To: <394757@nixpkgs.nixlore.dev>
References: <394757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394757/commits/4374e3c604fccfd6a547b9dae5feaf967f1eb5e5
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gz/gz-tools/package.nix | 87 ++++++++++++++++++++++++++++
 1 file changed, 87 insertions(+)
 create mode 100644 pkgs/by-name/gz/gz-tools/package.nix

diff --git a/pkgs/by-name/gz/gz-tools/package.nix b/pkgs/by-name/gz/gz-tools/package.nix
new file mode 100644
index 000000000000..a5e03ee442af
--- /dev/null
+++ b/pkgs/by-name/gz/gz-tools/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  cmake,
+  backward-cpp,
+  gz-cmake,
+  ruby,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+  pname = "gz-tools";
+  version = "2.0.2";
+
+  src = fetchFromGitHub {
+    owner = "gazebosim";
+    repo = "gz-tools";
+    rev = "gz-tools${lib.head (lib.splitString "." finalAttrs.version)}_${finalAttrs.version}";
+    hash = "sha256-CY+W1jWIkszKwKuLgKmJpZMXHn0RnueMHFSDhOXIzLg=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs =
+    [
+      gz-cmake
+      ruby
+    ]
+    ++ lib.optionals finalAttrs.cmakeDefinitions.USE_SYSTEM_BACKWARDCPP [
+      backward-cpp
+    ];
+
+  strictDeps = true;
+
+  cmakeDefinitions = {
+    # gz-tools requires the system backward-cpp
+    # to provide BackwardCpp.cmake or backward-cpp.cmak,
+    # which is currently not the case in Nixpkgs.
+    USE_SYSTEM_BACKWARDCPP = false;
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
+  passthru = {
+    tests = {
+      check = finalAttrs.finalPackage.overrideAttrs {
+        doCheck = true;
+
+        nativeCheckInputs = [
+          ruby
+        ];
+      };
+    };
+
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Command line tools for the Gazebo libraries";
+    homepage = "https://github.com/gazebosim/gz-tools";
+    changelog = "https://github.com/gazebosim/gz-tools/blob/${finalAttrs.src.rev}/Changelog.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ShamrockLee ];
+    mainProgram = "gz";
+    platforms = lib.platforms.all;
+  };
+})
