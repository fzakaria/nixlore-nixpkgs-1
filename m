From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] orthanc-framework: init at 1.12.6
Date: Wed, 19 Mar 2025 19:36:02 +0000
Message-ID: <391361.patch.0ef10d438deb@nixpkgs.nixlore.dev>
In-Reply-To: <391361@nixpkgs.nixlore.dev>
References: <391361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391361/commits/0ef10d438deb8c4b71b661670a9b6186eaf4df58
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orthanc-framework/package.nix | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/or/orthanc-framework/package.nix

diff --git a/pkgs/by-name/or/orthanc-framework/package.nix b/pkgs/by-name/or/orthanc-framework/package.nix
new file mode 100644
index 000000000000..037044b68a6f
--- /dev/null
+++ b/pkgs/by-name/or/orthanc-framework/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  orthanc,
+  gtest,
+  icu,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "orthanc-framework";
+  inherit (orthanc)
+    src
+    version
+    nativeBuildInputs
+    strictDeps
+    cmakeFlags
+    ;
+
+  sourceRoot = "${finalAttrs.src.name}/OrthancFramework/SharedLibrary";
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  buildInputs = orthanc.buildInputs ++ [
+    icu
+  ];
+
+  NIX_LDFLAGS = lib.strings.concatStringsSep " " [
+    "-L${lib.getLib zlib}"
+    "-lz"
+    "-L${lib.getLib gtest}"
+    "-lgtest"
+  ];
+
+  meta = {
+    description = "SDK for building Orthanc plugins and related applications";
+    homepage = "https://www.orthanc-server.com/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ drupol ];
+    platforms = lib.platforms.linux;
+  };
+})
