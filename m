From: "NewDawn0" <newdawn.v0.0+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/20] Add dirstack package
Date: Fri, 13 Dec 2024 17:37:36 +0000
Message-ID: <364975.patch.ffd6fb824d11@nixpkgs.nixlore.dev>
In-Reply-To: <364975@nixpkgs.nixlore.dev>
References: <364975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364975/commits/ffd6fb824d1146410ad2ff5aabb67681a7ca10a7
X-GitHub-Login: NewDawn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A cd quicklist interface
---
 pkgs/by-name/di/dirstack/package.nix | 43 ++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/di/dirstack/package.nix

diff --git a/pkgs/by-name/di/dirstack/package.nix b/pkgs/by-name/di/dirstack/package.nix
new file mode 100644
index 000000000000..fde4f61b6d70
--- /dev/null
+++ b/pkgs/by-name/di/dirstack/package.nix
@@ -0,0 +1,43 @@
+{
+  fetchFromGitHub,
+  fzf,
+  lib,
+  rustPlatform,
+  stdenv,
+}: let
+  src = fetchFromGitHub {
+    owner = "NewDawn0";
+    repo = "dirStack";
+    rev = "8ef0f19ae366868fb046f6acb0d396bc8436ef31";
+    hash = "sha256-mzw3uDZ0eM81WJM0YNcOlMHs4fNMUBgwxS6VBSS+VS8=";
+  };
+  meta = with lib; {
+    description = "A cd quicklist";
+    homepage = "https://github.com/NewDawn0/dirStack";
+    maintainers = with maintainers; [NewDawn0];
+    license = licenses.mit;
+  };
+  pkg = rustPlatform.buildRustPackage {
+    inherit meta src;
+    pname = "dirStack";
+    version = "1.0.0";
+    propagatedBuildInputs = [fzf];
+    cargoLock.lockFile = "${src}/Cargo.lock";
+  };
+in
+  stdenv.mkDerivation {
+    inherit meta;
+    name = "dirStack-wrapped";
+    version = "1.0.0";
+    phases = ["installPhase"];
+    installPhase = ''
+      mkdir -p $out/bin $out/lib
+      cp ${pkg}/bin/dirStack $out/bin/
+      echo "#!/usr/bin/env bash" > $out/lib/SOURCE_ME.sh
+      $out/bin/dirStack --init >> $out/lib/SOURCE_ME.sh
+      chmod +x $out/lib/SOURCE_ME.sh
+    '';
+    shellHook = ''
+      source $out/lib/SOURCE_ME.sh
+    '';
+  }
