From: "Taliyah Webb" <taliyahmail@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] xdragon: manual migration to pkgs/by-name
Date: Sat, 22 Mar 2025 18:33:17 +0000
Message-ID: <392171.patch.a9c22aa99aa0@nixpkgs.nixlore.dev>
In-Reply-To: <392171@nixpkgs.nixlore.dev>
References: <392171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392171/commits/a9c22aa99aa055c6131563974533d588f3786548
X-GitHub-Login: panicrune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdragon/package.nix | 38 +++++++++++++++++++++++++++++
 pkgs/tools/X11/xdragon/default.nix  | 38 -----------------------------
 pkgs/top-level/all-packages.nix     |  2 +-
 3 files changed, 39 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/xd/xdragon/package.nix
 delete mode 100644 pkgs/tools/X11/xdragon/default.nix

diff --git a/pkgs/by-name/xd/xdragon/package.nix b/pkgs/by-name/xd/xdragon/package.nix
new file mode 100644
index 000000000000..9af7cffc4c03
--- /dev/null
+++ b/pkgs/by-name/xd/xdragon/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  gtk3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xdragon";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "mwh";
+    repo = "dragon";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-wqG6idlVvdN+sPwYgWu3UL0la5ssvymZibiak3KeV7M=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ gtk3 ];
+
+  installFlags = [ "PREFIX=${placeholder "out"}" ];
+  postInstall = ''
+    ln -s $out/bin/dragon $out/bin/xdragon
+  '';
+
+  meta = with lib; {
+    description = "Simple drag-and-drop source/sink for X or Wayland (called dragon in upstream)";
+    homepage = "https://github.com/mwh/dragon";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [
+      das_j
+      taliyahwebb
+    ];
+    mainProgram = "xdragon";
+  };
+})
diff --git a/pkgs/tools/X11/xdragon/default.nix b/pkgs/tools/X11/xdragon/default.nix
deleted file mode 100644
index 9af7cffc4c03..000000000000
--- a/pkgs/tools/X11/xdragon/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  gtk3,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xdragon";
-  version = "1.2.0";
-
-  src = fetchFromGitHub {
-    owner = "mwh";
-    repo = "dragon";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-wqG6idlVvdN+sPwYgWu3UL0la5ssvymZibiak3KeV7M=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ gtk3 ];
-
-  installFlags = [ "PREFIX=${placeholder "out"}" ];
-  postInstall = ''
-    ln -s $out/bin/dragon $out/bin/xdragon
-  '';
-
-  meta = with lib; {
-    description = "Simple drag-and-drop source/sink for X or Wayland (called dragon in upstream)";
-    homepage = "https://github.com/mwh/dragon";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [
-      das_j
-      taliyahwebb
-    ];
-    mainProgram = "xdragon";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2b93992f27b4..08372eab1c4a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17701,7 +17701,7 @@ with pkgs;
     stdenv = gccStdenv;
   };
 
-  xdragon = lowPrio (callPackage ../tools/X11/xdragon { });
+  xdragon = lowPrio (callPackage ../by-name/xd/xdragon/package.nix { });
 
   sail-riscv = callPackage ../applications/virtualization/sail-riscv {
     inherit (ocamlPackages) sail;
