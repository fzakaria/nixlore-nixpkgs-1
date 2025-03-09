From: "cjshearer" <cjshearer@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] ideamaker: fix jq missing for updateScript
Date: Sun, 09 Mar 2025 15:35:48 +0000
Message-ID: <388453.patch.c75490342370@nixpkgs.nixlore.dev>
In-Reply-To: <388453@nixpkgs.nixlore.dev>
References: <388453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388453/commits/c75490342370d951f4eb569811627b13b6d8dd8b
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/id/ideamaker/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/id/ideamaker/package.nix b/pkgs/by-name/id/ideamaker/package.nix
index 485de67d0aca..f43ca2035098 100644
--- a/pkgs/by-name/id/ideamaker/package.nix
+++ b/pkgs/by-name/id/ideamaker/package.nix
@@ -9,6 +9,7 @@
   fetchurl,
   ilmbase,
   jemalloc,
+  jq,
   lib,
   libcork,
   libGLU,
@@ -170,6 +171,7 @@ stdenv.mkDerivation (finalAttrs: {
     runtimeInputs = [
       curl
       common-updater-scripts
+      jq
     ];
     text = ''
       update-source-version ideamaker "$(
