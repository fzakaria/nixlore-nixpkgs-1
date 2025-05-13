From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] workflows/check-format: run on all files
Date: Tue, 13 May 2025 06:33:02 +0000
Message-ID: <406680.patch.1893f5439e49@nixpkgs.nixlore.dev>
In-Reply-To: <406680@nixpkgs.nixlore.dev>
References: <406680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406680/commits/1893f5439e495a4cd301aedd2acf45903cdb6ea7
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was run on .nix files only, but we recently added keep-sorted,
editorconfig-checker and actionlint to treefmt, so CI needs to check all
files instead.
---
 ci/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/ci/default.nix b/ci/default.nix
index 619580035392..dd39e082a6fb 100644
--- a/ci/default.nix
+++ b/ci/default.nix
@@ -63,10 +63,7 @@ let
       fs = pkgs.lib.fileset;
       nixFilesSrc = fs.toSource {
         root = ../.;
-        fileset = fs.difference (fs.unions [
-          (fs.fileFilter (file: file.hasExt "nix") ../.)
-          ../.git-blame-ignore-revs
-        ]) (fs.maybeMissing ../.git);
+        fileset = fs.difference ../. (fs.maybeMissing ../.git);
       };
     in
     {
