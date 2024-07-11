From: "Alexander Fuchs" <alex.fu27@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kdePackages.kommit: fix kommitdiff/kommitmerge wrapper scripts
Date: Thu, 11 Jul 2024 14:17:48 +0000
Message-ID: <326325.patch.ccd9ae5013b6@nixpkgs.nixlore.dev>
In-Reply-To: <326325@nixpkgs.nixlore.dev>
References: <326325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326325/commits/ccd9ae5013b6b0da8083af7b1c56b0df7c307a81
X-GitHub-Login: alex-fu27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/misc/kommit/default.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/kde/misc/kommit/default.nix b/pkgs/kde/misc/kommit/default.nix
index dfe49e56a7db..9ea6750fbd57 100644
--- a/pkgs/kde/misc/kommit/default.nix
+++ b/pkgs/kde/misc/kommit/default.nix
@@ -17,5 +17,23 @@ mkKdeDerivation rec {
   extraNativeBuildInputs = [ pkg-config ];
   extraBuildInputs = [ libgit2 ];
 
+  patchPhase = ''
+    cat > src/data/kommitdiff.sh <<EOF
+#!/bin/sh
+$out/bin/kommit diff "\$@"
+EOF
+    cat > src/data/kommitmerge.sh <<EOF
+#!/bin/sh
+$out/bin/kommit merge "\$@"
+EOF
+  '';
+
+  dontWrapQtApps = true;
+  preFixup = ''
+    wrapQtApp $out/bin/kommit
+    patchShebangs --host $out/bin/kommitdiff
+    patchShebangs --host $out/bin/kommitmerge
+  '';
+
   meta.license = [ lib.licenses.gpl3Only ];
 }
