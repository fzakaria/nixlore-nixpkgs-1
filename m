From: "Tom Wieczorek" <tom@bibbu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] yx: 1.0.0 -> 1.0.1
Date: Sat, 27 Jan 2024 21:59:42 +0000
Message-ID: <284344.patch.15a135a391d6@nixpkgs.nixlore.dev>
In-Reply-To: <284344@nixpkgs.nixlore.dev>
References: <284344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284344/commits/15a135a391d68ca9c397af0112c36291c9d4d90d
X-GitHub-Login: twz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Fix wrong version number
* Fix man page installation
---
 pkgs/tools/text/yx/default.nix | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/text/yx/default.nix b/pkgs/tools/text/yx/default.nix
index ec308bcfbad2..f5862bd383e4 100644
--- a/pkgs/tools/text/yx/default.nix
+++ b/pkgs/tools/text/yx/default.nix
@@ -1,19 +1,21 @@
 { lib
 , stdenv
 , fetchFromGitLab
+, fetchpatch
 , libyaml
 , testers
+, installShellFiles
 , yx
 }:
 stdenv.mkDerivation rec {
   pname = "yx";
-  version = "1.0.0";
+  version = "1.0.1";
 
   src = fetchFromGitLab {
     owner = "tomalok";
     repo = "yx";
     rev = version;
-    sha256 = "sha256-oY61V9xP0DwRooabzi0XtaFsQa2GwYbuvxfERXQtYcA=";
+    sha256 = "sha256-SGbvmwm2xxRTULzmfloOnMqoSO3TghWDlMMFaEE5v7E=";
   };
 
   makeFlags = [
@@ -22,10 +24,26 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
 
+  nativeBuildInputs = [ installShellFiles ];
+
   buildInputs = [ libyaml ];
 
+  patches = [
+    # https://gitlab.com/tomalok/yx/-/merge_requests/8
+    (fetchpatch {
+      url = "https://gitlab.com/tomalok/yx/-/commit/6ed4358f6930f4f5e44480c0ec7d3d7ea085d372.diff";
+      hash = "sha256-4OeYv1l+YkDTc1ZI+gH7I9wGlnXn5vGFqgpPwBz1HyI=";
+    })
+  ];
+
   doCheck = true;
 
+  postInstall = ''
+    installManPage $out/usr/share/man/man1/yx.1
+    rm $out/usr/share/man/man1/yx.1
+    find $out/usr -type d -empty -delete
+  '';
+
   passthru.tests.version = testers.testVersion {
     package = yx;
     command = "${meta.mainProgram} -v";
