From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] tests.devShellTools: Fix release.nix / ofborg eval
Date: Fri, 05 Jul 2024 11:16:56 +0000
Message-ID: <324789.patch.32c9e3193cb0@nixpkgs.nixlore.dev>
In-Reply-To: <324789@nixpkgs.nixlore.dev>
References: <324789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324789/commits/32c9e3193cb0b4e263707fc7bba0ef6d1541b952
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dev-shell-tools/tests/default.nix             | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/dev-shell-tools/tests/default.nix b/pkgs/build-support/dev-shell-tools/tests/default.nix
index d78372b11ae0..fa52a20e8b89 100644
--- a/pkgs/build-support/dev-shell-tools/tests/default.nix
+++ b/pkgs/build-support/dev-shell-tools/tests/default.nix
@@ -13,14 +13,23 @@ let
     concatLines
     escapeShellArg
     isString
+    mapAttrs
     mapAttrsToList
     ;
 in
 lib.recurseIntoAttrs {
 
-  nixos = lib.recurseIntoAttrs {
-    inherit (nixosTests) docker-tools-nix-shell;
-  };
+  nixos = lib.recurseIntoAttrs (
+    # This should have been a simple optioanlAttrs, but release.nix is very picky.
+    # > cannot find attribute `tests.devShellTools.nixos.docker-tools-nix-shell'
+    let
+      tests = {
+        inherit (nixosTests) docker-tools-nix-shell;
+      };
+    in
+    if stdenv.hostPlatform.system == "x86_64-linux" then tests else
+      mapAttrs (k: v: emptyFile) tests
+  );
 
   # nix-build -A tests.devShellTools.valueToString
   valueToString =
