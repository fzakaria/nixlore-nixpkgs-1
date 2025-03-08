From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libz: 1.2.8.2015.12.26-unstable-2018-03-31 -> 1.2.8.2025.03.07
Date: Sat, 08 Mar 2025 07:09:21 +0000
Message-ID: <388143.patch.bf39f30a7689@nixpkgs.nixlore.dev>
In-Reply-To: <388143@nixpkgs.nixlore.dev>
References: <388143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388143/commits/bf39f30a76898d9da6d38746aadf03e1c0f529ca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libz/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/libz/package.nix b/pkgs/by-name/li/libz/package.nix
index b403ad43f59d..a7bca564e783 100644
--- a/pkgs/by-name/li/libz/package.nix
+++ b/pkgs/by-name/li/libz/package.nix
@@ -2,18 +2,18 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  unstableGitUpdater,
+  gitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libz";
-  version = "1.2.8.2015.12.26-unstable-2018-03-31";
+  version = "1.2.8.2025.03.07";
 
   src = fetchFromGitLab {
     owner = "sortix";
     repo = "libz";
-    rev = "752c1630421502d6c837506d810f7918ac8cdd27";
-    hash = "sha256-AQuZ0BOl1iP5Nub+tVwctlE2tfJe4Sq/KDGkjwBbsV4=";
+    tag = "libz-${finalAttrs.version}";
+    hash = "sha256-tr9r0X+iHz3LZFgIxi3JMQUnSlyTRtAIhtjwI+DIhpc=";
   };
 
   outputs = [
@@ -22,8 +22,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   outputDoc = "dev"; # single tiny man3 page
 
-  passthru.updateScript = unstableGitUpdater {
-    tagPrefix = "libz-";
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "libz-";
   };
 
   meta = {
