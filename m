From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gz-utils: init at 3.1.1
Date: Wed, 23 Apr 2025 19:54:56 +0000
Message-ID: <401219.patch.b9e4c667fd4f@nixpkgs.nixlore.dev>
In-Reply-To: <401219@nixpkgs.nixlore.dev>
References: <401219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401219/commits/b9e4c667fd4f3e2a05ef422065707638684a2f26
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gz/gz-utils/package.nix | 35 ++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/gz/gz-utils/package.nix

diff --git a/pkgs/by-name/gz/gz-utils/package.nix b/pkgs/by-name/gz/gz-utils/package.nix
new file mode 100644
index 000000000000..1a4bf09d40a1
--- /dev/null
+++ b/pkgs/by-name/gz/gz-utils/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  gz-cmake,
+  spdlog,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gz-utils";
+  version = "3.1.1";
+
+  src = fetchFromGitHub {
+    owner = "gazebosim";
+    repo = "gz-utils";
+    tag = "gz-utils${lib.versions.major finalAttrs.version}_${finalAttrs.version}";
+    hash = "sha256-fYzysdB608jfMb/EbqiGD4hXmPxcaVTUrt9Wx0dBlto=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    gz-cmake
+    spdlog
+  ];
+
+  meta = {
+    description = "General purpose utility classes and functions for the Gazebo libraries";
+    homepage = "https://gazebosim.org/home";
+    changelog = "https://github.com/gazebosim/gz-utils/blob/${finalAttrs.src.tag}/Changelog.md";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+    maintainers = with lib.maintainers; [ guelakais ];
+  };
+})
