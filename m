From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] darcs: add passthru.updateScript
Date: Sat, 28 Sep 2024 12:54:31 +0000
Message-ID: <345092.patch.1896f994ad4e@nixpkgs.nixlore.dev>
In-Reply-To: <345092@nixpkgs.nixlore.dev>
References: <345092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345092/commits/1896f994ad4e9f617571eb7337647d6fd50eb3f9
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/darcs-to-git/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/darcs-to-git/package.nix b/pkgs/by-name/da/darcs-to-git/package.nix
index 797099a1f712..5a4a1b196737 100644
--- a/pkgs/by-name/da/darcs-to-git/package.nix
+++ b/pkgs/by-name/da/darcs-to-git/package.nix
@@ -7,17 +7,18 @@
   diffutils,
   git,
   darcs,
+  unstableGitUpdater,
 }:
 
 stdenv.mkDerivation {
   pname = "darcs-to-git";
-  version = "2015-06-04";
+  version = "0-unstable-2015-06-04";
 
   src = fetchFromGitHub {
     owner = "purcell";
     repo = "darcs-to-git";
     rev = "e5fee32495908fe0f7d700644c7b37347b7a0a5b";
-    sha256 = "sha256-UQI3av+0zj1SNwEonwuk5n2RjZN3+tSJFJuFCjrorFM=";
+    hash = "sha256-UQI3av+0zj1SNwEonwuk5n2RjZN3+tSJFJuFCjrorFM=";
   };
 
   patchPhase =
@@ -39,7 +40,7 @@ stdenv.mkDerivation {
     install -vD darcs-to-git "$out/bin/darcs-to-git"
   '';
 
-  doCheck = true;
+  passthru.updateScript = unstableGitUpdater { };
 
   checkPhase = ''
     orig_dir="$(pwd)"
