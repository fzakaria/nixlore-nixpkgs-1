From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] folly: fix split outputs
Date: Sat, 30 Nov 2024 14:18:31 +0000
Message-ID: <360437.patch.012bca60e213@nixpkgs.nixlore.dev>
In-Reply-To: <360437@nixpkgs.nixlore.dev>
References: <360437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360437/commits/012bca60e213371e3c420412696f5731b843c710
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Downstream derivations were picking up references to the `dev` output
through indirect `__FILE__` usage in the headers. I borrowed and
modified this trick from the Boost package, where I believe vcunat
originated it. It’s not very pretty and it should be in a hook or
something, but it works at a pinch.

(cherry picked from commit fbdced9bb35a7a9619bfeab7a0244fd603fa6b03)
(cherry picked from commit 0581e31285f98d7e71ae4f8ab12d3c6e2873c554)
---
 pkgs/by-name/fo/folly/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
index b5999f17cbd0..050cbf86bcb3 100644
--- a/pkgs/by-name/fo/folly/package.nix
+++ b/pkgs/by-name/fo/folly/package.nix
@@ -7,6 +7,7 @@
   cmake,
   ninja,
   pkg-config,
+  removeReferencesTo,
 
   boost,
   double-conversion,
@@ -54,6 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     ninja
     pkg-config
+    removeReferencesTo
   ];
 
   # See CMake/folly-deps.cmake in the Folly source tree.
@@ -113,6 +115,18 @@ stdenv.mkDerivation (finalAttrs: {
         '@CMAKE_INSTALL_FULL_INCLUDEDIR@'
   '';
 
+  postFixup = ''
+    # Sanitize header paths to avoid runtime dependencies leaking in
+    # through `__FILE__`.
+    (
+      shopt -s globstar
+      for header in "$dev/include"/**/*.h; do
+        sed -i "1i#line 1 \"$header\"" "$header"
+        remove-references-to -t "$dev" "$header"
+      done
+    )
+  '';
+
   passthru = {
     # folly-config.cmake, will `find_package` these, thus there should be
     # a way to ensure abi compatibility.
