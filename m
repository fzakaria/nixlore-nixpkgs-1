From: "Lan Tian" <xuyh0120@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] igsc: init at 0.9.6
Date: Wed, 16 Apr 2025 04:58:31 +0000
Message-ID: <399062.patch.567702bb43bd@nixpkgs.nixlore.dev>
In-Reply-To: <399062@nixpkgs.nixlore.dev>
References: <399062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399062/commits/567702bb43bd4b62b54e498feb709c5e69e83eea
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ig/igsc/package.nix | 42 ++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ig/igsc/package.nix

diff --git a/pkgs/by-name/ig/igsc/package.nix b/pkgs/by-name/ig/igsc/package.nix
new file mode 100644
index 000000000000..aa5281d62be5
--- /dev/null
+++ b/pkgs/by-name/ig/igsc/package.nix
@@ -0,0 +1,42 @@
+{
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  stdenv,
+  cmake,
+  metee,
+  udev,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "igsc";
+  version = "0.9.6";
+  src = fetchFromGitHub {
+    owner = "intel";
+    repo = "igsc";
+    tag = "V${finalAttrs.version}";
+    hash = "sha256-ecjcDYirbJC2s48+SOwFuJAJQ6eaabTrmgTjgb+dXrA=";
+  };
+
+  buildInputs = [
+    metee
+    udev
+  ];
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [
+    "-DMETEE_LIB_PATH=${metee}/lib"
+    "-DMETEE_HEADER_PATH=${metee}/include"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    mainProgram = "igsc";
+    maintainers = with lib.maintainers; [ xddxdd ];
+    description = "Intel graphics system controller firmware update library";
+    homepage = "https://github.com/intel/igsc";
+    license = lib.licenses.asl20;
+    changelog = "https://github.com/intel/igsc/releases/tag/V${finalAttrs.version}";
+    platforms = lib.platforms.linux;
+  };
+})
