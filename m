From: "Taliyah Webb" <taliyahmail@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] xdragon: rename -> dragon-drop
Date: Sat, 22 Mar 2025 18:33:18 +0000
Message-ID: <392171.patch.3fd97beff121@nixpkgs.nixlore.dev>
In-Reply-To: <392171@nixpkgs.nixlore.dev>
References: <392171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392171/commits/3fd97beff1214436f4ca867629ce8f445ef9d11b
X-GitHub-Login: panicrune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mwh/dragon#17 nominates 'dragon-drop' as disambiguation
(https://github.com/mwh/dragon/issues/17#issuecomment-947332142)

xdragon alias for compatibility

'dragon' binary removal
pkg upstream suggests to use the disambiguating name exclusively

top-level/all-packages.nix lowPrio
lowPrio was introduced because kdePackages.dragon also produces a 'dragon'
binary (no longer needed, see above).
---
 doc/release-notes/rl-2505.section.md    |  4 +++
 pkgs/by-name/dr/dragon-drop/package.nix | 39 +++++++++++++++++++++++++
 pkgs/by-name/xd/xdragon/package.nix     | 38 ------------------------
 pkgs/top-level/aliases.nix              |  1 +
 pkgs/top-level/all-packages.nix         |  2 --
 5 files changed, 44 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/by-name/dr/dragon-drop/package.nix
 delete mode 100644 pkgs/by-name/xd/xdragon/package.nix

diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
index e386ead66797..229fec645214 100644
--- a/doc/release-notes/rl-2505.section.md
+++ b/doc/release-notes/rl-2505.section.md
@@ -21,6 +21,10 @@
 - [testers.shellcheck](https://nixos.org/manual/nixpkgs/unstable/#tester-shellcheck) now warns when `name` is not provided.
   The `name` argument will become mandatory in a future release.
 
+- `xdragon` package has been renamed to `dragon-drop`.
+  `xdragon` is an alias to `dragon-drop` and the package still provides `bin/xdragon`.
+  `bin/dragon` is no longer supplied.
+
 - The `nixLog*` family of functions made available through the standard environment have been rewritten to prefix messages with both the debug level and the function name of the caller.
   The `nixLog` function, which logs unconditionally, was also re-introduced and modified to prefix messages with the function name of the caller.
   For more information, [see this PR](https://github.com/NixOS/nixpkgs/pull/370742).
diff --git a/pkgs/by-name/dr/dragon-drop/package.nix b/pkgs/by-name/dr/dragon-drop/package.nix
new file mode 100644
index 000000000000..681f0fdee4d9
--- /dev/null
+++ b/pkgs/by-name/dr/dragon-drop/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  gtk3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dragon-drop";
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
+  makeFlags = [ "NAME=dragon-drop" ];
+  installFlags = [ "PREFIX=${placeholder "out"}" ];
+  postInstall = ''
+    ln -s $out/bin/dragon-drop $out/bin/xdragon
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
+    mainProgram = "dragon-drop";
+  };
+})
diff --git a/pkgs/by-name/xd/xdragon/package.nix b/pkgs/by-name/xd/xdragon/package.nix
deleted file mode 100644
index 9af7cffc4c03..000000000000
--- a/pkgs/by-name/xd/xdragon/package.nix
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
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d4b0ff8e5800..cf450932937e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1700,6 +1700,7 @@ mapAliases {
   xbmc-retroarch-advanced-launchers = throw "'xbmc-retroarch-advanced-launchers' has been renamed to/replaced by 'kodi-retroarch-advanced-launchers'"; # Converted to throw 2024-10-17
   xboxdrv = throw "'xboxdrv' has been dropped as it has been superseded by an in-tree kernel driver"; # Added 2024-12-25
   xdg_utils = throw "'xdg_utils' has been renamed to/replaced by 'xdg-utils'"; # Converted to throw 2024-10-17
+  xdragon = dragon-drop; # Added 2025-03-22
   xen-light = throw "'xen-light' has been renamed to/replaced by 'xen-slim'"; # Added 2024-06-30
   xen-slim = throw "'xen-slim' has been renamed to 'xen'. The old Xen package with built-in components no longer exists"; # Added 2024-10-05
   xen_4_16 = throw "While Xen 4.16 was still security-supported when it was removed from Nixpkgs, it would have reached its End of Life a couple of days after NixOS 24.11 released. To avoid shipping an insecure version of Xen, the Xen Project Hypervisor Maintenance Team decided to delete the derivation entirely"; # Added 2024-10-05
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 08372eab1c4a..a86d836625f1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17701,8 +17701,6 @@ with pkgs;
     stdenv = gccStdenv;
   };
 
-  xdragon = lowPrio (callPackage ../by-name/xd/xdragon/package.nix { });
-
   sail-riscv = callPackage ../applications/virtualization/sail-riscv {
     inherit (ocamlPackages) sail;
   };
