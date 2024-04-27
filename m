From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/31] zon2nix: migrate to by-name
Date: Sat, 27 Apr 2024 17:23:13 +0000
Message-ID: <307268.patch.dae63f829154@nixpkgs.nixlore.dev>
In-Reply-To: <307268@nixpkgs.nixlore.dev>
References: <307268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307268/commits/dae63f829154f48add758547a44d77794ba762a7
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zon2nix/package.nix | 40 +++++++++++++++++++++++++++++
 pkgs/tools/nix/zon2nix/default.nix  | 40 -----------------------------
 pkgs/top-level/all-packages.nix     |  2 +-
 3 files changed, 41 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/by-name/zo/zon2nix/package.nix
 delete mode 100644 pkgs/tools/nix/zon2nix/default.nix

diff --git a/pkgs/by-name/zo/zon2nix/package.nix b/pkgs/by-name/zo/zon2nix/package.nix
new file mode 100644
index 000000000000..e63533e0a9f5
--- /dev/null
+++ b/pkgs/by-name/zo/zon2nix/package.nix
@@ -0,0 +1,40 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, zig
+, nix
+}:
+
+stdenv.mkDerivation rec {
+  pname = "zon2nix";
+  version = "0.1.2";
+
+  src = fetchFromGitHub {
+    owner = "nix-community";
+    repo = "zon2nix";
+    rev = "v${version}";
+    hash = "sha256-pS0D+wdebtpNaGpDee9aBwEKTDvNU56VXer9uzULXcM=";
+  };
+
+  nativeBuildInputs = [
+    zig.hook
+  ];
+
+  zigBuildFlags = [
+    "-Dnix=${lib.getExe nix}"
+  ];
+
+  zigCheckFlags = [
+    "-Dnix=${lib.getExe nix}"
+  ];
+
+  meta = with lib; {
+    description = "Convert the dependencies in `build.zig.zon` to a Nix expression";
+    mainProgram = "zon2nix";
+    homepage = "https://github.com/nix-community/zon2nix";
+    changelog = "https://github.com/nix-community/zon2nix/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ figsoda ];
+    inherit (zig.meta) platforms;
+  };
+}
diff --git a/pkgs/tools/nix/zon2nix/default.nix b/pkgs/tools/nix/zon2nix/default.nix
deleted file mode 100644
index e63533e0a9f5..000000000000
--- a/pkgs/tools/nix/zon2nix/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, zig
-, nix
-}:
-
-stdenv.mkDerivation rec {
-  pname = "zon2nix";
-  version = "0.1.2";
-
-  src = fetchFromGitHub {
-    owner = "nix-community";
-    repo = "zon2nix";
-    rev = "v${version}";
-    hash = "sha256-pS0D+wdebtpNaGpDee9aBwEKTDvNU56VXer9uzULXcM=";
-  };
-
-  nativeBuildInputs = [
-    zig.hook
-  ];
-
-  zigBuildFlags = [
-    "-Dnix=${lib.getExe nix}"
-  ];
-
-  zigCheckFlags = [
-    "-Dnix=${lib.getExe nix}"
-  ];
-
-  meta = with lib; {
-    description = "Convert the dependencies in `build.zig.zon` to a Nix expression";
-    mainProgram = "zon2nix";
-    homepage = "https://github.com/nix-community/zon2nix";
-    changelog = "https://github.com/nix-community/zon2nix/blob/${src.rev}/CHANGELOG.md";
-    license = licenses.mpl20;
-    maintainers = with maintainers; [ figsoda ];
-    inherit (zig.meta) platforms;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f9fb11a597ea..4d09d40d631d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19989,7 +19989,7 @@ with pkgs;
 
   tockloader = callPackage ../development/tools/misc/tockloader { };
 
-  zon2nix = callPackage ../tools/nix/zon2nix {
+  zon2nix = callPackage ../by-name/zo/zon2nix/package.nix {
     zig = zig_0_11;
   };
 
