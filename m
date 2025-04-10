From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gz-cmake: init at 4_4.1.1
Date: Thu, 10 Apr 2025 19:51:35 +0000
Message-ID: <397794.patch.33e25d6d5f04@nixpkgs.nixlore.dev>
In-Reply-To: <397794@nixpkgs.nixlore.dev>
References: <397794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397794/commits/33e25d6d5f04fca6c4bf2ee682a45b78126c8d5b
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gz/gz-cmake/package.nix | 46 ++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/gz/gz-cmake/package.nix

diff --git a/pkgs/by-name/gz/gz-cmake/package.nix b/pkgs/by-name/gz/gz-cmake/package.nix
new file mode 100644
index 000000000000..2e977b6609f2
--- /dev/null
+++ b/pkgs/by-name/gz/gz-cmake/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  ruby,
+  doxygen,
+  graphviz,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gz-cmake";
+  version = "4.1.1";
+
+  src = fetchFromGitHub {
+    owner = "gazebosim";
+    repo = "gz-cmake";
+    tag = "gz-cmake${lib.versions.major finalAttrs.version}_${finalAttrs.version}";
+    hash = "sha256-BWgRm+3UW65Cu7TqXtFFG05JlYF52dbpAsIE8aDnJM0=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    doxygen
+    graphviz
+  ];
+
+  buildInputs = [
+    ruby
+  ];
+
+  cmakeFlags = [
+    "-DBUILD_TESTING=OFF"
+  ];
+
+  meta = {
+    description = "CMake modules to build Gazebo projects";
+    homepage = "https://github.com/gazebosim/gz-cmake";
+    changelog = "https://github.com/gazebosim/gz-cmake/releases/tag/gz-cmake${lib.versions.major finalAttrs.version}_${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ guelakais ];
+  };
+})
