From: "Anton Tetov" <anton@tetov.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] abb_libegm: init at 0-unstable-2023-02-22
Date: Wed, 18 Jun 2025 12:15:08 +0000
Message-ID: <417824.patch.471736bb42e5@nixpkgs.nixlore.dev>
In-Reply-To: <417824@nixpkgs.nixlore.dev>
References: <417824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417824/commits/471736bb42e5542b00e9e032f2e4ca4905954429
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ab/abb-libegm/package.nix | 42 ++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ab/abb-libegm/package.nix

diff --git a/pkgs/by-name/ab/abb-libegm/package.nix b/pkgs/by-name/ab/abb-libegm/package.nix
new file mode 100644
index 000000000000..19617821c207
--- /dev/null
+++ b/pkgs/by-name/ab/abb-libegm/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  unstableGitUpdater,
+  cmake,
+  boost186,
+  protobuf,
+}:
+
+stdenv.mkDerivation {
+  pname = "abb-libegm";
+  version = "0-unstable-2023-02-22";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ros-industrial";
+    repo = "abb_libegm";
+    rev = "2c9350abfb67131cae796805fed8cd6eeb2ab7f9";
+    hash = "sha256-jZ5MDYwviID55ltcnmM0XlWkvubRizHB7KCeF6JuQdg=";
+  };
+
+  buildInputs = [
+    boost186
+    protobuf
+  ];
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "C++ library for interfacing with ABB robot controllers through the Externally Guided Motion (EGM) interface";
+    homepage = "https://github.com/ros-industrial/abb_libegm";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ tetov ];
+  };
+}
