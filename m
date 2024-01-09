From: "esthromeris" <esthromeris@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] igir: use autoPatchelfHook
Date: Tue, 09 Jan 2024 14:18:02 +0000
Message-ID: <279842.patch.b19c0e84e472@nixpkgs.nixlore.dev>
In-Reply-To: <279842@nixpkgs.nixlore.dev>
References: <279842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279842/commits/b19c0e84e472a74a974a636105857e81237bac7a
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes https://github.com/NixOS/nixpkgs/issues/279695
---
 pkgs/by-name/ig/igir/package.nix  | 44 +++++++++++++++++++++++++++++++
 pkgs/tools/games/igir/default.nix | 31 ----------------------
 pkgs/top-level/all-packages.nix   |  2 --
 3 files changed, 44 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/by-name/ig/igir/package.nix
 delete mode 100644 pkgs/tools/games/igir/default.nix

diff --git a/pkgs/by-name/ig/igir/package.nix b/pkgs/by-name/ig/igir/package.nix
new file mode 100644
index 000000000000..80e22a5e4334
--- /dev/null
+++ b/pkgs/by-name/ig/igir/package.nix
@@ -0,0 +1,44 @@
+{ lib
+, buildNpmPackage
+, fetchFromGitHub
+
+# for patching bundled 7z binary from the 7zip-bin node module
+# at lib/node_modules/igir/node_modules/7zip-bin/linux/x64/7za
+, autoPatchelfHook
+, stdenv
+}:
+
+buildNpmPackage rec {
+  pname = "igir";
+  version = "2.2.1";
+
+  src = fetchFromGitHub {
+    owner = "emmercm";
+    repo = "igir";
+    rev = "v${version}";
+    hash = "sha256-MlLnnwlqFkzSZi+6OGS/ZPYRPjV7CY/piFvilwhhR9A=";
+  };
+
+  npmDepsHash = "sha256-yVo2ZKu2lEOYG12Gk5GQXamprkP5jEyKlSTZdPjNWQM=";
+
+  # I have no clue why I have to do this
+  postPatch = ''
+    patchShebangs scripts/update-readme-help.sh
+  '';
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  buildInputs = [ stdenv.cc.cc.lib ];
+
+  # from lib/node_modules/igir/node_modules/@node-rs/crc32-linux-x64-musl/crc32.linux-x64-musl.node
+  # Irrelevant to our use
+  autoPatchelfIgnoreMissingDeps = [ "libc.musl-x86_64.so.1" ];
+
+  meta = with lib; {
+    description = "A video game ROM collection manager to help filter, sort, patch, archive, and report on collections on any OS";
+    homepage = "https://igir.io";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ TheBrainScrambler ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/tools/games/igir/default.nix b/pkgs/tools/games/igir/default.nix
deleted file mode 100644
index 4f4cf048a659..000000000000
--- a/pkgs/tools/games/igir/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ lib
-, buildNpmPackage
-, fetchFromGitHub
-}:
-
-buildNpmPackage rec {
-  pname = "igir";
-  version = "2.2.1";
-
-  src = fetchFromGitHub {
-    owner = "emmercm";
-    repo = "igir";
-    rev = "v${version}";
-    hash = "sha256-MlLnnwlqFkzSZi+6OGS/ZPYRPjV7CY/piFvilwhhR9A=";
-  };
-
-  npmDepsHash = "sha256-yVo2ZKu2lEOYG12Gk5GQXamprkP5jEyKlSTZdPjNWQM=";
-
-  # I have no clue why I have to do this
-  postPatch = ''
-    patchShebangs scripts/update-readme-help.sh
-  '';
-
-  meta = with lib; {
-    description = "A video game ROM collection manager to help filter, sort, patch, archive, and report on collections on any OS";
-    homepage = "https://igir.io";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ TheBrainScrambler ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0bc53c7d5d01..a9982028f404 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1909,8 +1909,6 @@ with pkgs;
 
   hyperpotamus = callPackage ../tools/misc/hyperpotamus { };
 
-  igir = callPackage ../tools/games/igir { };
-
   immich-cli = callPackage ../tools/misc/immich-cli { };
 
   inherit (callPackage ../tools/networking/ivpn/default.nix {}) ivpn ivpn-service;
