From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] gz-math: init at 8.0.0
Date: Mon, 31 Mar 2025 01:13:42 +0000
Message-ID: <394757.patch.98a99d612ee1@nixpkgs.nixlore.dev>
In-Reply-To: <394757@nixpkgs.nixlore.dev>
References: <394757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394757/commits/98a99d612ee194efeca4abca16118feb4a2859b7
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gz/gz-math/package.nix | 74 +++++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/gz/gz-math/package.nix

diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
new file mode 100644
index 000000000000..466563acde73
--- /dev/null
+++ b/pkgs/by-name/gz/gz-math/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  cmake,
+  eigen,
+  gz-cmake,
+  gz-utils,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+  pname = "gz-math";
+  version = "8.0.0";
+
+  src = fetchFromGitHub {
+    owner = "gazebosim";
+    repo = "gz-math";
+    rev = "gz-math${lib.head (lib.splitString "." finalAttrs.version)}_${finalAttrs.version}";
+    hash = "sha256-3+846hhsaBaiFLIURlXQx6Z1+VYfp9UZgjdl96JvrRw=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    eigen
+    gz-cmake
+    gz-utils
+  ];
+
+  strictDeps = true;
+
+  cmakeDefinitions = {
+    SKIP_SWIG = true;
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
+    description = "General purpose math library for robot applications";
+    homepage = "https://github.com/gazebosim/gz-math";
+    changelog = "https://github.com/gazebosim/gz-math/blob/${finalAttrs.src.rev}/Changelog.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ShamrockLee ];
+    mainProgram = "gz-math";
+    platforms = lib.platforms.all;
+  };
+})
