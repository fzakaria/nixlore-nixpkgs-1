From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] cliphist: move to by-name
Date: Tue, 15 Oct 2024 09:46:38 +0000
Message-ID: <348746.patch.6322278b28ef@nixpkgs.nixlore.dev>
In-Reply-To: <348746@nixpkgs.nixlore.dev>
References: <348746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348746/commits/6322278b28ef4399e7a6fb92eeed05df433c6f30
X-GitHub-Login: vinylen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cliphist/package.nix    | 32 +++++++++++++++++++++++++
 pkgs/tools/wayland/cliphist/default.nix | 32 -------------------------
 pkgs/top-level/all-packages.nix         |  2 --
 3 files changed, 32 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/by-name/cl/cliphist/package.nix
 delete mode 100644 pkgs/tools/wayland/cliphist/default.nix

diff --git a/pkgs/by-name/cl/cliphist/package.nix b/pkgs/by-name/cl/cliphist/package.nix
new file mode 100644
index 000000000000..343444d79ffe
--- /dev/null
+++ b/pkgs/by-name/cl/cliphist/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "cliphist";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "sentriz";
+    repo = "cliphist";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-AWLcHUwFphfUt6gCal+/OqfRmXs7I1m2Xcshe7kPFxQ=";
+  };
+
+  vendorHash = "sha256-gG8v3JFncadfCEUa7iR6Sw8nifFNTciDaeBszOlGntU=";
+
+  postInstall = ''
+    cp ${src}/contrib/* $out/bin/
+  '';
+
+  meta = with lib; {
+    description = "Wayland clipboard manager";
+    homepage = "https://github.com/sentriz/cliphist";
+    license = licenses.gpl3Only;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ dit7ya ];
+    mainProgram = "cliphist";
+  };
+}
diff --git a/pkgs/tools/wayland/cliphist/default.nix b/pkgs/tools/wayland/cliphist/default.nix
deleted file mode 100644
index 343444d79ffe..000000000000
--- a/pkgs/tools/wayland/cliphist/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "cliphist";
-  version = "0.6.0";
-
-  src = fetchFromGitHub {
-    owner = "sentriz";
-    repo = "cliphist";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-AWLcHUwFphfUt6gCal+/OqfRmXs7I1m2Xcshe7kPFxQ=";
-  };
-
-  vendorHash = "sha256-gG8v3JFncadfCEUa7iR6Sw8nifFNTciDaeBszOlGntU=";
-
-  postInstall = ''
-    cp ${src}/contrib/* $out/bin/
-  '';
-
-  meta = with lib; {
-    description = "Wayland clipboard manager";
-    homepage = "https://github.com/sentriz/cliphist";
-    license = licenses.gpl3Only;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ dit7ya ];
-    mainProgram = "cliphist";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb4244945335..55f814f4e4c9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4416,8 +4416,6 @@ with pkgs;
 
   clapboard = callPackage ../tools/wayland/clapboard { };
 
-  cliphist = callPackage ../tools/wayland/cliphist { };
-
   clipman = callPackage ../tools/wayland/clipman { };
 
   kabeljau = callPackage ../games/kabeljau { };
