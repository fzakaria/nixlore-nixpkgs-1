From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cue2pops: move to by-name; format via nixfmt-rfc-style
Date: Sat, 06 Jul 2024 22:08:25 +0000
Message-ID: <325128.patch.018df08ae2e5@nixpkgs.nixlore.dev>
In-Reply-To: <325128@nixpkgs.nixlore.dev>
References: <325128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325128/commits/018df08ae2e5cac201c9d63161735831602d9484
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cue2pops/package.nix   | 34 ++++++++++++++++++++++++++
 pkgs/tools/cd-dvd/cue2pops/default.nix | 33 -------------------------
 pkgs/top-level/all-packages.nix        |  2 --
 3 files changed, 34 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/by-name/cu/cue2pops/package.nix
 delete mode 100644 pkgs/tools/cd-dvd/cue2pops/default.nix

diff --git a/pkgs/by-name/cu/cue2pops/package.nix b/pkgs/by-name/cu/cue2pops/package.nix
new file mode 100644
index 000000000000..6660c6eb954d
--- /dev/null
+++ b/pkgs/by-name/cu/cue2pops/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation {
+  pname = "cue2pops";
+  version = "unstable-2018-01-04";
+
+  src = fetchFromGitHub {
+    owner = "makefu";
+    repo = "cue2pops-linux";
+    rev = "541863adf23fdecde92eba5899f8d58586ca4551";
+    sha256 = "05w84726g3k33rz0wwb9v77g7xh4cnhy9sxlpilf775nli9bynrk";
+  };
+
+  dontConfigure = true;
+
+  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
+
+  installPhase = ''
+    install --directory --mode=755 $out/bin
+    install --mode=755 cue2pops $out/bin
+  '';
+
+  meta = with lib; {
+    description = "Convert CUE to ISO suitable to POPStarter";
+    homepage = "https://github.com/makefu/cue2pops-linux";
+    maintainers = with maintainers; [ AndersonTorres ];
+    platforms = platforms.all;
+    mainProgram = "cue2pops";
+  };
+}
diff --git a/pkgs/tools/cd-dvd/cue2pops/default.nix b/pkgs/tools/cd-dvd/cue2pops/default.nix
deleted file mode 100644
index 6cb93b3e04be..000000000000
--- a/pkgs/tools/cd-dvd/cue2pops/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-}:
-
-stdenv.mkDerivation {
-  pname = "cue2pops";
-  version = "unstable-2018-01-04";
-
-  src = fetchFromGitHub {
-    owner = "makefu";
-    repo = "cue2pops-linux";
-    rev = "541863adf23fdecde92eba5899f8d58586ca4551";
-    sha256 = "05w84726g3k33rz0wwb9v77g7xh4cnhy9sxlpilf775nli9bynrk";
-  };
-
-  dontConfigure = true;
-
-  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
-
-  installPhase = ''
-    install --directory --mode=755 $out/bin
-    install --mode=755 cue2pops $out/bin
-  '';
-
-  meta = with lib; {
-    description = "Convert CUE to ISO suitable to POPStarter";
-    homepage = "https://github.com/makefu/cue2pops-linux";
-    maintainers = with maintainers; [ AndersonTorres ];
-    platforms = platforms.all;
-    mainProgram = "cue2pops";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5447ab209937..c4d0f93dabb1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4398,8 +4398,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Cocoa;
   };
 
-  cue2pops = callPackage ../tools/cd-dvd/cue2pops { };
-
   cabal2nix-unwrapped = haskell.lib.compose.justStaticExecutables
     (haskellPackages.generateOptparseApplicativeCompletions [ "cabal2nix" ] haskellPackages.cabal2nix);
 
