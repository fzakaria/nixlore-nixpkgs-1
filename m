From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] darcs: 0-unstable-2015-06-04 -> 0-unstable-2024-02-20
Date: Sat, 28 Sep 2024 12:54:32 +0000
Message-ID: <345092.patch.705db7803991@nixpkgs.nixlore.dev>
In-Reply-To: <345092@nixpkgs.nixlore.dev>
References: <345092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345092/commits/705db7803991a474a155aa51dcd8ddd6ef629cb7
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/darcs-to-git/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/darcs-to-git/package.nix b/pkgs/by-name/da/darcs-to-git/package.nix
index 5a4a1b196737..e3abd5d2e484 100644
--- a/pkgs/by-name/da/darcs-to-git/package.nix
+++ b/pkgs/by-name/da/darcs-to-git/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation {
   pname = "darcs-to-git";
-  version = "0-unstable-2015-06-04";
+  version = "0-unstable-2024-02-20";
 
   src = fetchFromGitHub {
     owner = "purcell";
     repo = "darcs-to-git";
-    rev = "e5fee32495908fe0f7d700644c7b37347b7a0a5b";
-    hash = "sha256-UQI3av+0zj1SNwEonwuk5n2RjZN3+tSJFJuFCjrorFM=";
+    rev = "2a31a95726658fef1b48e1f0010928fc2a69d5bf";
+    hash = "sha256-ep36lAYUnO3kX0ff3PxrBHog5CIGsJaERiNN5DmmAQI=";
   };
 
   patchPhase =
@@ -42,6 +42,8 @@ stdenv.mkDerivation {
 
   passthru.updateScript = unstableGitUpdater { };
 
+  doCheck = true;
+
   checkPhase = ''
     orig_dir="$(pwd)"
     darcs_repos="$(pwd)/darcs_test_repos"
