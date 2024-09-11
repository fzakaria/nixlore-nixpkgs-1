From: "Shadaj Laddad" <shadaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sapling: pin to Python 3.11
Date: Wed, 11 Sep 2024 12:50:35 +0000
Message-ID: <341190.patch.c4f239a82330@nixpkgs.nixlore.dev>
In-Reply-To: <341190@nixpkgs.nixlore.dev>
References: <341190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341190/commits/c4f239a823307f822ba4ff7221614b6c234d9766
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c29ef94279196e90b732abd41712562889aa004d)
---
 pkgs/applications/version-management/sapling/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/sapling/default.nix b/pkgs/applications/version-management/sapling/default.nix
index 660aec98f94a..099900b1ebd1 100644
--- a/pkgs/applications/version-management/sapling/default.nix
+++ b/pkgs/applications/version-management/sapling/default.nix
@@ -1,6 +1,6 @@
 { lib
 , stdenv
-, python3Packages
+, python311Packages
 , fetchFromGitHub
 , fetchurl
 , sd
@@ -84,7 +84,7 @@ let
       substituteInPlace build-tar.py \
         --replace-fail 'run(yarn + ["--cwd", src_join(), "install", "--prefer-offline"])' 'pass'
 
-      ${python3Packages.python}/bin/python3 build-tar.py \
+      ${python311Packages.python}/bin/python3 build-tar.py \
         --output isl-dist.tar.xz \
         --yarn 'yarn --offline --frozen-lockfile --ignore-engines --ignore-scripts --no-progress'
 
@@ -102,7 +102,7 @@ let
   };
 in
 # Builds the main `sl` binary and its Python extensions
-python3Packages.buildPythonApplication {
+python311Packages.buildPythonApplication {
   pname = "sapling";
   inherit src version;
 
