From: "kkflt" <lolbri34423@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dam: init at 0-unstable-2025-04-20
Date: Fri, 27 Jun 2025 17:58:29 +0000
Message-ID: <420590.patch.2ce4bc4cf428@nixpkgs.nixlore.dev>
In-Reply-To: <420590@nixpkgs.nixlore.dev>
References: <420590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420590/commits/2ce4bc4cf428e8723ed702bee4ac56901ebb7a56
X-GitHub-Login: kkflt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dam/package.nix | 47 +++++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/da/dam/package.nix

diff --git a/pkgs/by-name/da/dam/package.nix b/pkgs/by-name/da/dam/package.nix
new file mode 100644
index 000000000000..7a139b94c138
--- /dev/null
+++ b/pkgs/by-name/da/dam/package.nix
@@ -0,0 +1,47 @@
+{
+  fetchgit,
+  lib,
+  stdenv,
+  pkg-config,
+  wayland-protocols,
+  wayland-scanner,
+  wayland,
+  fcft,
+  pixman,
+  patches ? [ ],
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dam";
+  version = "0-unstable-2025-4-20";
+
+  src = fetchgit {
+    url = "https://codeberg.org/sewn/dam.git";
+    hash = "sha256-+DozBpc3vMQ/Wmp5WuYuL00lWCFQLUGMGPwtWiBZdqc=";
+    fetchSubmodules = true;
+  };
+
+  inherit patches;
+
+  nativeBuildInputs = [
+    pkg-config
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    wayland
+    wayland-protocols
+    fcft
+    pixman
+  ];
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  meta = with lib; {
+    homepage = "https://codeberg.org/sewn/dam";
+    description = "Dam is a itsy-bitsy dwm-esque bar for river";
+    license = licenses.mit;
+    maintainers = [ ];
+    platforms = platforms.linux;
+  };
+})
