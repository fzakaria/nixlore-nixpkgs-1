From: =?utf-8?q?Sergio_Migu=C3=A9ns_Iglesias?= <sergio@lony.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwlb: init at 0-unstable-2024-05-17
Date: Mon, 08 Jul 2024 21:48:08 +0000
Message-ID: <325656.patch.69df11a3d138@nixpkgs.nixlore.dev>
In-Reply-To: <325656@nixpkgs.nixlore.dev>
References: <325656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325656/commits/69df11a3d1387a43c7e61ad1e755b64b37ac6b0b
X-GitHub-Login: lonyelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: DontEatOreo <57304299+DontEatOreo@users.noreply.github.com>
Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/by-name/dw/dwlb/package.nix | 62 ++++++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/dw/dwlb/package.nix

diff --git a/pkgs/by-name/dw/dwlb/package.nix b/pkgs/by-name/dw/dwlb/package.nix
new file mode 100644
index 000000000000..9afd5dc9850b
--- /dev/null
+++ b/pkgs/by-name/dw/dwlb/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  writeText,
+  pkg-config,
+  wayland,
+  wayland-protocols,
+  pixman,
+  fcft,
+  # Boolean flags
+  withCustomConfigH ? (configH != null),
+  # Configurable options
+  configH ? null,
+}:
+assert withCustomConfigH -> configH != null;
+stdenv.mkDerivation {
+  pname = "dwlb";
+  version = "0-unstable-2024-05-17";
+
+  src = fetchFromGitHub {
+    owner = "kolunmi";
+    repo = "dwlb";
+    rev = "0daa1c1fdd82c4d790e477bf171e23ca2fdfa0cb";
+    hash = "sha256-Bu20IqRwBP1WRBgbcEQU4Q2BZ2FBnVaySOTsCn0iSSE=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    wayland
+    wayland-protocols
+    pixman
+    fcft
+  ];
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  # Allow alternative config.def.h usage. Taken from dwl.nix.
+  postPatch =
+    let
+      configFile =
+        if lib.isDerivation configH || builtins.isPath configH then
+          configH
+        else
+          writeText "config.h" configH;
+    in
+    lib.optionalString withCustomConfigH "cp ${configFile} config.h";
+
+  installFlags = [ "PREFIX=$(out)" ];
+
+  meta = {
+    description = "A fast, feature-complete bar for dwl";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ lonyelon ];
+    inherit (wayland.meta) platforms;
+    mainProgram = "dwlb";
+  };
+}
