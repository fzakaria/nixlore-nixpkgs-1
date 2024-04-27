From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/31] ztags: migrate to by-name
Date: Sat, 27 Apr 2024 17:23:14 +0000
Message-ID: <307268.patch.d65acfa03d7d@nixpkgs.nixlore.dev>
In-Reply-To: <307268@nixpkgs.nixlore.dev>
References: <307268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307268/commits/d65acfa03d7d06e2615e9db742722434cd91a094
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zt/ztags/package.nix             | 36 +++++++++++++++++++
 pkgs/development/tools/misc/ztags/default.nix | 36 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 37 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/zt/ztags/package.nix
 delete mode 100644 pkgs/development/tools/misc/ztags/default.nix

diff --git a/pkgs/by-name/zt/ztags/package.nix b/pkgs/by-name/zt/ztags/package.nix
new file mode 100644
index 000000000000..d599da435efd
--- /dev/null
+++ b/pkgs/by-name/zt/ztags/package.nix
@@ -0,0 +1,36 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, scdoc
+, zig
+}:
+
+stdenv.mkDerivation {
+  pname = "ztags";
+  version = "unstable-2023-09-07";
+
+  src = fetchFromGitHub {
+    owner = "gpanders";
+    repo = "ztags";
+    rev = "6cdbd6dcdeda0d1ab9ad30261000e3d21b2407e6";
+    hash = "sha256-lff5L7MG8RJdJM/YebJKDkKfkG4oumC0HytiCUOUG5Q=";
+  };
+
+  nativeBuildInputs = [
+    scdoc
+    zig.hook
+  ];
+
+  postInstall = ''
+    zig build docs --prefix $out
+  '';
+
+  meta = with lib; {
+    description = "Generate tags files for Zig projects";
+    homepage = "https://github.com/gpanders/ztags";
+    license = licenses.mit;
+    maintainers = with maintainers; [ figsoda ];
+    mainProgram = "ztags";
+    inherit (zig.meta) platforms;
+  };
+}
diff --git a/pkgs/development/tools/misc/ztags/default.nix b/pkgs/development/tools/misc/ztags/default.nix
deleted file mode 100644
index d599da435efd..000000000000
--- a/pkgs/development/tools/misc/ztags/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, scdoc
-, zig
-}:
-
-stdenv.mkDerivation {
-  pname = "ztags";
-  version = "unstable-2023-09-07";
-
-  src = fetchFromGitHub {
-    owner = "gpanders";
-    repo = "ztags";
-    rev = "6cdbd6dcdeda0d1ab9ad30261000e3d21b2407e6";
-    hash = "sha256-lff5L7MG8RJdJM/YebJKDkKfkG4oumC0HytiCUOUG5Q=";
-  };
-
-  nativeBuildInputs = [
-    scdoc
-    zig.hook
-  ];
-
-  postInstall = ''
-    zig build docs --prefix $out
-  '';
-
-  meta = with lib; {
-    description = "Generate tags files for Zig projects";
-    homepage = "https://github.com/gpanders/ztags";
-    license = licenses.mit;
-    maintainers = with maintainers; [ figsoda ];
-    mainProgram = "ztags";
-    inherit (zig.meta) platforms;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4d09d40d631d..9c2593cabf8f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19993,7 +19993,7 @@ with pkgs;
     zig = zig_0_11;
   };
 
-  ztags = callPackage ../development/tools/misc/ztags {
+  ztags = callPackage ../by-name/zt/ztags/package.nix {
     zig = zig_0_11;
   };
 
