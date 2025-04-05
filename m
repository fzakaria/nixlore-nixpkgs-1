From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] meshlab-unstable: modernize
Date: Sat, 05 Apr 2025 11:11:33 +0000
Message-ID: <396295.patch.9f7318cc3952@nixpkgs.nixlore.dev>
In-Reply-To: <396295@nixpkgs.nixlore.dev>
References: <396295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396295/commits/9f7318cc3952a6e639d28f2d9783230c87cfbfd9
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meshlab-unstable/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/meshlab-unstable/package.nix b/pkgs/by-name/me/meshlab-unstable/package.nix
index 23ea4b2c63c9..539f51baba50 100644
--- a/pkgs/by-name/me/meshlab-unstable/package.nix
+++ b/pkgs/by-name/me/meshlab-unstable/package.nix
@@ -29,14 +29,15 @@ let
   tinygltf-src = fetchFromGitHub {
     owner = "syoyo";
     repo = "tinygltf";
-    rev = "v2.6.3";
+    tag = "v2.6.3";
     hash = "sha256-IyezvHzgLRyc3z8HdNsQMqDEhP+Ytw0stFNak3C8lTo=";
   };
+
   # requires submodules to build
   lib3mf-src = fetchFromGitHub {
     owner = "3MFConsortium";
     repo = "lib3mf";
-    rev = "v2.3.2";
+    tag = "v2.3.2";
     fetchSubmodules = true;
     hash = "sha256-pKjnN9H6/A2zPvzpFed65J+mnNwG/dkSE2/pW7IlN58=";
   };
@@ -50,7 +51,7 @@ stdenv.mkDerivation {
     repo = "meshlab";
     # note that this is in branch devel
     rev = "72142583980b6dbfc5b85c6cca226a72f48497a9";
-    sha256 = "1q7qga4d82pvpcbsp9pi2i7nzdbflhp6q0d3y31kpch9r3r9pzks";
+    hash = "sha256-ev6b8sgJsjvD8KMBbC6kbrVvTxTxpqsXu/sK1Ih6+OA=";
     # needed for an updated version of vcg in their submodule
     fetchSubmodules = true;
   };
