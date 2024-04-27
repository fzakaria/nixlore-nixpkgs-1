From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/31] minizign: migrate to by-name
Date: Sat, 27 Apr 2024 17:23:07 +0000
Message-ID: <307268.patch.b30ad03ede7a@nixpkgs.nixlore.dev>
In-Reply-To: <307268@nixpkgs.nixlore.dev>
References: <307268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307268/commits/b30ad03ede7a22452b9a42170b30ad8d7e0f0f3c
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minizign/package.nix     | 30 ++++++++++++++++++++++++
 pkgs/tools/security/minizign/default.nix | 30 ------------------------
 pkgs/top-level/all-packages.nix          |  2 +-
 3 files changed, 31 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/by-name/mi/minizign/package.nix
 delete mode 100644 pkgs/tools/security/minizign/default.nix

diff --git a/pkgs/by-name/mi/minizign/package.nix b/pkgs/by-name/mi/minizign/package.nix
new file mode 100644
index 000000000000..45f4ae688558
--- /dev/null
+++ b/pkgs/by-name/mi/minizign/package.nix
@@ -0,0 +1,30 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, zig
+}:
+
+stdenv.mkDerivation {
+  pname = "minizign";
+  version = "unstable-2023-08-13";
+
+  src = fetchFromGitHub {
+    owner = "jedisct1";
+    repo = "zig-minisign";
+    rev = "47edc26d0c7bcfb531fe08e3b2411d8dda516d47";
+    hash = "sha256-zyxjUFxg+VufEVycYGCQPdjERE3p5Vz5iIi2UDujEjI=";
+  };
+
+  nativeBuildInputs = [
+    zig.hook
+  ];
+
+  meta = with lib; {
+    description = "Minisign reimplemented in Zig";
+    homepage = "https://github.com/jedisct1/zig-minisign";
+    license = licenses.isc;
+    maintainers = with maintainers; [ figsoda ];
+    mainProgram = "minizign";
+    inherit (zig.meta) platforms;
+  };
+}
diff --git a/pkgs/tools/security/minizign/default.nix b/pkgs/tools/security/minizign/default.nix
deleted file mode 100644
index 45f4ae688558..000000000000
--- a/pkgs/tools/security/minizign/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, zig
-}:
-
-stdenv.mkDerivation {
-  pname = "minizign";
-  version = "unstable-2023-08-13";
-
-  src = fetchFromGitHub {
-    owner = "jedisct1";
-    repo = "zig-minisign";
-    rev = "47edc26d0c7bcfb531fe08e3b2411d8dda516d47";
-    hash = "sha256-zyxjUFxg+VufEVycYGCQPdjERE3p5Vz5iIi2UDujEjI=";
-  };
-
-  nativeBuildInputs = [
-    zig.hook
-  ];
-
-  meta = with lib; {
-    description = "Minisign reimplemented in Zig";
-    homepage = "https://github.com/jedisct1/zig-minisign";
-    license = licenses.isc;
-    maintainers = with maintainers; [ figsoda ];
-    mainProgram = "minizign";
-    inherit (zig.meta) platforms;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0c0dc5fd57e7..960567e4e492 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9994,7 +9994,7 @@ with pkgs;
 
   ministat = callPackage ../tools/misc/ministat { };
 
-  minizign = callPackage ../tools/security/minizign {
+  minizign = callPackage ../by-name/mi/minizign/package.nix {
     zig = zig_0_11;
   };
 
