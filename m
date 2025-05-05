From: "Nadir Ishiguro" <23151917+nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clifm: cleanup
Date: Mon, 05 May 2025 14:30:47 +0000
Message-ID: <404383.patch.e4f758c7b96e@nixpkgs.nixlore.dev>
In-Reply-To: <404383@nixpkgs.nixlore.dev>
References: <404383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404383/commits/e4f758c7b96e1786c7e44083bce53426edb6911c
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  - add versionCheckHook
  - add nix-update-script
  - use finalAttrs
  - remove with lib
  - shorten description
---
 pkgs/by-name/cl/clifm/package.nix | 24 ++++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/cl/clifm/package.nix b/pkgs/by-name/cl/clifm/package.nix
index 4dba26a424d3..61398c22a792 100644
--- a/pkgs/by-name/cl/clifm/package.nix
+++ b/pkgs/by-name/cl/clifm/package.nix
@@ -7,16 +7,18 @@
   file,
   readline,
   python3,
+  nix-update-script,
+  versionCheckHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "clifm";
   version = "1.25";
 
   src = fetchFromGitHub {
     owner = "leo-arch";
     repo = "clifm";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Q4BzkLclJJGybx6tnOhfRE3X5iFtuYTfbAvSLO7isX4=";
   };
 
@@ -35,12 +37,18 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  meta = with lib; {
+  nativeCheckInputs = [ versionCheckHook ];
+  doCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
     homepage = "https://github.com/leo-arch/clifm";
-    description = "CliFM is a CLI-based, shell-like, and non-curses terminal file manager written in C: simple, fast, extensible, and lightweight as hell";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ nadir-ishiguro ];
-    platforms = platforms.unix;
+    changelog = "https://github.com/leo-arch/clifm/releases/tag/v${finalAttrs.version}";
+    description = "A CLI-based, shell-like, and non-curses terminal file manager";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ nadir-ishiguro ];
+    platforms = lib.platforms.unix;
     mainProgram = "clifm";
   };
-}
+})
