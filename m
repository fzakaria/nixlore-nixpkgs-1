From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ament_cmake: init at 2.7.3
Date: Wed, 23 Apr 2025 16:54:33 +0000
Message-ID: <401178.patch.da665107ff8b@nixpkgs.nixlore.dev>
In-Reply-To: <401178@nixpkgs.nixlore.dev>
References: <401178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401178/commits/da665107ff8b26fef10f16210bba2efe01f2d8b4
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

d
---
 pkgs/by-name/am/ament_cmake/package.nix | 34 +++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/am/ament_cmake/package.nix

diff --git a/pkgs/by-name/am/ament_cmake/package.nix b/pkgs/by-name/am/ament_cmake/package.nix
new file mode 100644
index 000000000000..7d610cfc1f60
--- /dev/null
+++ b/pkgs/by-name/am/ament_cmake/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ament_cmake";
+  version = "2.7.3";
+  src = fetchFromGitHub {
+    owner = "ament";
+    repo = "ament_cmake";
+    rev = finalAttrs.version;
+    hash = "sha256-KLSyQpO7JCxIsi7wzKxv0XYO762/wIez80LRYMfKT8Y=";
+  };
+
+  # Skip unnecessary build steps
+  dontConfigure = true;
+  dontBuild = true;
+
+  # Install all files to $out
+  installPhase = ''
+    mkdir -p $out
+    cp -r . $out/
+  '';
+
+  meta = {
+    description = "CMake build system infrastructure for ROS 2 packages";
+    homepage = "https://github.com/ament/ament_cmake";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ guelakais ];
+    platforms = lib.platforms.all;
+  };
+})
