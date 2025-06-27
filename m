From: "Klaus T. Aehlig" <aehlig@linta.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] justbuild: 1.5.3 -> 1.6.0
Date: Fri, 27 Jun 2025 14:12:10 +0000
Message-ID: <420543.patch.cd415067b310@nixpkgs.nixlore.dev>
In-Reply-To: <420543@nixpkgs.nixlore.dev>
References: <420543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420543/commits/cd415067b3102c467c129c6ad2bcc1824fb78cab
X-GitHub-Login: aehlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/just-buildsystem/justbuild/releases/tag/v1.6.0
---
 pkgs/by-name/ju/justbuild/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ju/justbuild/package.nix b/pkgs/by-name/ju/justbuild/package.nix
index 5e7ccc9d91a7..040400b29016 100644
--- a/pkgs/by-name/ju/justbuild/package.nix
+++ b/pkgs/by-name/ju/justbuild/package.nix
@@ -33,13 +33,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "justbuild";
-  version = "1.5.3";
+  version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = "just-buildsystem";
     repo = "justbuild";
     rev = "refs/tags/v${version}";
-    hash = "sha256-1qVe2s3MCmFm4hAwFwGn1jj6eVcBnvhvuK3OnNEuxQM=";
+    hash = "sha256-tHqWZyCR9s/dG5FpfpLCy5F9Mm+/ztzwA1Z3LY73Ams=";
   };
 
   bazelapi = fetchurl {
@@ -66,7 +66,7 @@ stdenv.mkDerivation rec {
     # Using fmt 10 because this is the same version upstream currently
     # uses for bundled builds
     # For future updates: The currently used version can be found in the file
-    # etc/repos.json: https://github.com/just-buildsystem/justbuild/blob/master/etc/repos.json
+    # etc/repos.in.json: https://github.com/just-buildsystem/justbuild/blob/master/etc/repos.in.json
     # under the key .repositories.fmt
     fmt_10
     microsoft-gsl
@@ -89,10 +89,10 @@ stdenv.mkDerivation rec {
     ''
       sed -i -e 's|\./bin/just-mr.py|${python3}/bin/python3 ./bin/just-mr.py|' bin/bootstrap.py
       sed -i -e 's|#!/usr/bin/env python3|#!${python3}/bin/python3|' bin/parallel-bootstrap-traverser.py
-      jq '.repositories.protobuf.pkg_bootstrap.local_path = "${protobuf}"' etc/repos.json > etc/repos.json.patched
-      mv etc/repos.json.patched etc/repos.json
-      jq '.repositories.com_github_grpc_grpc.pkg_bootstrap.local_path = "${grpc}"' etc/repos.json > etc/repos.json.patched
-      mv etc/repos.json.patched etc/repos.json
+      jq '.repositories.protobuf.pkg_bootstrap.local_path = "${protobuf}"' etc/repos.in.json > etc/repos.in.json.patched
+      mv etc/repos.in.json.patched etc/repos.in.json
+      jq '.repositories.com_github_grpc_grpc.pkg_bootstrap.local_path = "${grpc}"' etc/repos.in.json > etc/repos.in.json.patched
+      mv etc/repos.in.json.patched etc/repos.in.json
       jq '.unknown.PATH = []' etc/toolchain/CC/TARGETS > etc/toolchain/CC/TARGETS.patched
       mv etc/toolchain/CC/TARGETS.patched etc/toolchain/CC/TARGETS
     ''
