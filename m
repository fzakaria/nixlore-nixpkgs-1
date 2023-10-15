From: "nek0" <nek0@nek0.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] zug: init at 0.1.0
Date: Sun, 15 Oct 2023 02:09:13 +0000
Message-ID: <261138.patch.3542ebb79df4@nixpkgs.nixlore.dev>
In-Reply-To: <261138@nixpkgs.nixlore.dev>
References: <261138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261138/commits/3542ebb79df4b261a2723187fa3f032594e43600
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lager/package.nix |  2 +-
 pkgs/by-name/zu/zug/package.nix   | 30 ++++++++++++++++++++++++++++++
 2 files changed, 31 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/zu/zug/package.nix

diff --git a/pkgs/by-name/la/lager/package.nix b/pkgs/by-name/la/lager/package.nix
index 29a67119c14f..05e9fdb893fa 100644
--- a/pkgs/by-name/la/lager/package.nix
+++ b/pkgs/by-name/la/lager/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     homepage    = "https://github.com/arximboldi/lager";
     description = "library for functional interactive c++ programs";
-    license     = licenses.lgpl3Plus;
+    license     = licenses.mit;
     maintainers = with maintainers; [ nek0 ];
   };
 }
diff --git a/pkgs/by-name/zu/zug/package.nix b/pkgs/by-name/zu/zug/package.nix
new file mode 100644
index 000000000000..3626de7d98df
--- /dev/null
+++ b/pkgs/by-name/zu/zug/package.nix
@@ -0,0 +1,30 @@
+{ callPackage, stdenv, lib, pkgs,
+  fetchFromGitHub,
+  cmake, boost
+}:
+
+
+stdenv.mkDerivation rec {
+  pname = "zug";
+  version = "0.1.0";
+  src = fetchFromGitHub {
+    owner = "arximboldi";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-7xTMDhPIx1I1PiYNanGUsK8pdrWuemMWM7BW+NQs2BQ=";
+  };
+  buildInputs = [
+    cmake
+    boost
+  ];
+  cmakeFlags = [
+    "-Dzug_BUILD_TESTS=OFF"
+    "-Dzug_BUILD_EXAMPLES=OFF"
+  ];
+  meta = with lib; {
+    homepage    = "https://github.com/arximboldi/zug";
+    description = "library for functional interactive c++ programs";
+    maintainers = with maintainers; [ nek0 ];
+    license     = licenses.boost;
+  };
+}
