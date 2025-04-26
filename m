From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] prrte: Fix RiscV cross-compile
Date: Sat, 26 Apr 2025 15:16:21 +0000
Message-ID: <402061.patch.d9c222c81435@nixpkgs.nixlore.dev>
In-Reply-To: <402061@nixpkgs.nixlore.dev>
References: <402061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402061/commits/d9c222c81435b7d11b39e778405bf4de66f74783
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prrte/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/pr/prrte/package.nix b/pkgs/by-name/pr/prrte/package.nix
index 6e6089f50321..845bf3bb5115 100644
--- a/pkgs/by-name/pr/prrte/package.nix
+++ b/pkgs/by-name/pr/prrte/package.nix
@@ -75,6 +75,12 @@ stdenv.mkDerivation rec {
     pmix
   ];
 
+  # Setting this manually, required for RiscV cross-compile
+  configureFlags = [
+    "--with-pmix=${lib.getDev pmix}"
+    "--with-pmix-libdir=${lib.getLib pmix}/lib"
+  ];
+
   enableParallelBuilding = true;
 
   meta = {
