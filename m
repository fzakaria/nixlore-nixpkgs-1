From: "WhenFreedom" <97380298+WhenFreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Rename default.nix to package.nix
Date: Thu, 28 Mar 2024 04:00:04 +0000
Message-ID: <299648.patch.b99d87907364@nixpkgs.nixlore.dev>
In-Reply-To: <299648@nixpkgs.nixlore.dev>
References: <299648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299648/commits/b99d879073644d479aa0f36c636efa51f3e4daf9
X-GitHub-Login: WhenFreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swhkd/default.nix | 36 -------------------------------
 pkgs/by-name/sw/swhkd/package.nix | 36 +++++++++++++++++++++++++++++++
 2 files changed, 36 insertions(+), 36 deletions(-)
 delete mode 100644 pkgs/by-name/sw/swhkd/default.nix
 create mode 100644 pkgs/by-name/sw/swhkd/package.nix

diff --git a/pkgs/by-name/sw/swhkd/default.nix b/pkgs/by-name/sw/swhkd/default.nix
deleted file mode 100644
index 4ad479134e47..000000000000
--- a/pkgs/by-name/sw/swhkd/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{lib, rustPlatform, fetchFromGitHub, pkg-config, pkgs }:
-
-  rustPlatform.buildRustPackage rec {
-    pname = "swhkd";
-    version = "1.2.1";
-
-    src = fetchFromGitHub {
-        owner = "waycrate";
-        repo = "swhkd";
-        rev = "refs/tags/${version}";
-        hash = "sha256-VQW01j2RxhLUx59LAopZEdA7TyZBsJrF1Ym3LumvFqA=";
-      };
-
-    nativeBuildInputs = with pkgs; [
-      pkg-config
-    ];
-
-    cargoHash = "sha256-NAVqwYJA0+X0dFC3PBaW+QJxvJtSgl4Y/VNfNO3jnLA=";
-
-    preBuild = ''
-      cargo generate-lockfile
-    '';
-
-    buildInputs = with pkgs; [
-      systemd
-      gcc.cc.libgcc
-    ];
-
-    meta = with lib; {
-        description = "Wayland fork of sxhkd";
-        homepage = "https://github.com/waycrate/swhkd";
-        license = licenses.bsd2;
-        maintainers = with maintainers; [ WhenFreedom ];
-        mainProgram = "swhkd";
-      };
-  }
diff --git a/pkgs/by-name/sw/swhkd/package.nix b/pkgs/by-name/sw/swhkd/package.nix
new file mode 100644
index 000000000000..4ad479134e47
--- /dev/null
+++ b/pkgs/by-name/sw/swhkd/package.nix
@@ -0,0 +1,36 @@
+{lib, rustPlatform, fetchFromGitHub, pkg-config, pkgs }:
+
+  rustPlatform.buildRustPackage rec {
+    pname = "swhkd";
+    version = "1.2.1";
+
+    src = fetchFromGitHub {
+        owner = "waycrate";
+        repo = "swhkd";
+        rev = "refs/tags/${version}";
+        hash = "sha256-VQW01j2RxhLUx59LAopZEdA7TyZBsJrF1Ym3LumvFqA=";
+      };
+
+    nativeBuildInputs = with pkgs; [
+      pkg-config
+    ];
+
+    cargoHash = "sha256-NAVqwYJA0+X0dFC3PBaW+QJxvJtSgl4Y/VNfNO3jnLA=";
+
+    preBuild = ''
+      cargo generate-lockfile
+    '';
+
+    buildInputs = with pkgs; [
+      systemd
+      gcc.cc.libgcc
+    ];
+
+    meta = with lib; {
+        description = "Wayland fork of sxhkd";
+        homepage = "https://github.com/waycrate/swhkd";
+        license = licenses.bsd2;
+        maintainers = with maintainers; [ WhenFreedom ];
+        mainProgram = "swhkd";
+      };
+  }
