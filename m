From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] figma-agent: move to by-name; nixfmt
Date: Sat, 28 Sep 2024 03:14:48 +0000
Message-ID: <345000.patch.963a5fe26b26@nixpkgs.nixlore.dev>
In-Reply-To: <345000@nixpkgs.nixlore.dev>
References: <345000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345000/commits/963a5fe26b2650a484bc009230ff5a59d00169be
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/figma-agent/default.nix          | 45 -------------------
 pkgs/by-name/fi/figma-agent/package.nix       | 39 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 39 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/applications/graphics/figma-agent/default.nix
 create mode 100644 pkgs/by-name/fi/figma-agent/package.nix

diff --git a/pkgs/applications/graphics/figma-agent/default.nix b/pkgs/applications/graphics/figma-agent/default.nix
deleted file mode 100644
index a6bf008e8295..000000000000
--- a/pkgs/applications/graphics/figma-agent/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{ lib
-, fetchFromGitHub
-, rustPlatform
-, pkg-config
-, fontconfig
-, freetype
-}:
-let
-  inherit (rustPlatform) buildRustPackage bindgenHook;
-
-  version = "0.3.2";
-in
-buildRustPackage {
-  pname = "figma-agent";
-  inherit version;
-
-  src = fetchFromGitHub {
-    owner = "neetly";
-    repo = "figma-agent-linux";
-    rev = version;
-    sha256 = "sha256-iXLQOc8gomOik+HIIoviw19II5MD6FM0W5DT3aqtIcM=";
-  };
-
-  cargoHash = "sha256-ulYDKMMtKfBYur34CVhac4uaU0kfdkeBCCP/heuUZek=";
-
-  nativeBuildInputs = [
-    pkg-config
-    bindgenHook
-  ];
-
-  buildInputs = [
-    fontconfig
-    freetype
-  ];
-
-  doCheck = true;
-
-  meta = with lib; {
-    homepage = "https://github.com/neetly/figma-agent-linux";
-    description = "Figma Agent for Linux (a.k.a. Font Helper)";
-    license = licenses.mit;
-    maintainers = with maintainers; [ ercao ];
-    mainProgram = "figma-agent";
-  };
-}
diff --git a/pkgs/by-name/fi/figma-agent/package.nix b/pkgs/by-name/fi/figma-agent/package.nix
new file mode 100644
index 000000000000..3af45ee0ff1a
--- /dev/null
+++ b/pkgs/by-name/fi/figma-agent/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  fontconfig,
+  freetype,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "figma-agent";
+  version = "0.3.2";
+
+  src = fetchFromGitHub {
+    owner = "neetly";
+    repo = "figma-agent-linux";
+    rev = "refs/tags/${version}";
+    sha256 = "sha256-iXLQOc8gomOik+HIIoviw19II5MD6FM0W5DT3aqtIcM=";
+  };
+
+  cargoHash = "sha256-ulYDKMMtKfBYur34CVhac4uaU0kfdkeBCCP/heuUZek=";
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    fontconfig
+    freetype
+  ];
+
+  meta = {
+    homepage = "https://github.com/neetly/figma-agent-linux";
+    description = "Figma Agent for Linux (a.k.a. Font Helper)";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ercao ];
+    mainProgram = "figma-agent";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a83767058ee7..41ba5a295bdb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -626,8 +626,6 @@ with pkgs;
 
   fh = callPackage ../tools/nix/fh { };
 
-  figma-agent = callPackage ../applications/graphics/figma-agent { };
-
   firefly-desktop = callPackage ../applications/misc/firefly-desktop { };
 
   frece = callPackage ../development/tools/frece { };
