From: "Mathew Polzin" <matt.polzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] elmPackages.elm-test: fix noBrokenSymlinks errors
Date: Sat, 15 Feb 2025 06:10:27 +0000
Message-ID: <382234.patch.02f9c742acbe@nixpkgs.nixlore.dev>
In-Reply-To: <382234@nixpkgs.nixlore.dev>
References: <382234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382234/commits/02f9c742acbece70f720c6b88e14860a1b9ae7e9
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken symlinks to build tools for elm-test can be cleaned up in the
installed node_modules folder.
---
 .../compilers/elm/packages/elm-test/default.nix            | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/compilers/elm/packages/elm-test/default.nix b/pkgs/development/compilers/elm/packages/elm-test/default.nix
index 7e413845bf91..6b4e66a11f99 100644
--- a/pkgs/development/compilers/elm/packages/elm-test/default.nix
+++ b/pkgs/development/compilers/elm/packages/elm-test/default.nix
@@ -23,6 +23,13 @@ buildNpmPackage rec {
 
   dontNpmBuild = true;
 
+  postInstall = ''
+    # clean up broken symlinks to build tool binaries
+    find $out/lib/node_modules/elm-test/node_modules/.bin \
+      -xtype l \
+      -delete
+  '';
+
   meta = {
     changelog = "https://github.com/rtfeldman/node-test-runner/blob/${src.rev}/CHANGELOG.md";
     description = "Runs elm-test suites from Node.js";
