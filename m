From: "Rodney Lorrimar" <dev@rodney.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libadwaita: Fully move demo files to devdoc output
Date: Sun, 11 Feb 2024 00:56:53 +0000
Message-ID: <287903.patch.5222465234b9@nixpkgs.nixlore.dev>
In-Reply-To: <287903@nixpkgs.nixlore.dev>
References: <287903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287903/commits/5222465234b92964917c55fe7711e88743bdeb82
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, only `bin/adwaita-1-demo` was split to the
libadwaita.devdoc output.

The demo also has a launcher, icon, etc, which were polluting
libadwaita.out.
---
 pkgs/development/libraries/libadwaita/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/libadwaita/default.nix b/pkgs/development/libraries/libadwaita/default.nix
index 76fbf815525e..2835668a9cd6 100644
--- a/pkgs/development/libraries/libadwaita/default.nix
+++ b/pkgs/development/libraries/libadwaita/default.nix
@@ -102,6 +102,11 @@ stdenv.mkDerivation rec {
   postFixup = ''
     # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
     moveToOutput "share/doc" "$devdoc"
+
+    # Put all resources related to demo app into devdoc output.
+    for d in applications icons metainfo; do
+      moveToOutput "share/$d" "$devdoc"
+    done
   '';
 
   passthru = {
