From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] clickable: Add updateScript & more precise changelog link
Date: Sat, 29 Jun 2024 12:57:42 +0000
Message-ID: <323368.patch.3fb9151e4367@nixpkgs.nixlore.dev>
In-Reply-To: <323368@nixpkgs.nixlore.dev>
References: <323368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323368/commits/3fb9151e436711f4b491dbf8ed69ab568bf7dfcd
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickable/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/clickable/package.nix b/pkgs/by-name/cl/clickable/package.nix
index d92c78508df9..512430b59995 100644
--- a/pkgs/by-name/cl/clickable/package.nix
+++ b/pkgs/by-name/cl/clickable/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitLab,
+  gitUpdater,
   python3Packages,
   stdenv,
 }:
@@ -70,11 +71,15 @@ python3Packages.buildPythonApplication rec {
       "test_restricted_arch"
     ];
 
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
   meta = {
     description = "Build system for Ubuntu Touch apps";
     mainProgram = "clickable";
     homepage = "https://clickable-ut.dev";
-    changelog = "https://clickable-ut.dev/en/latest/changelog.html";
+    changelog = "https://clickable-ut.dev/en/latest/changelog.html#changes-in-v${
+      lib.strings.replaceStrings [ "." ] [ "-" ] version
+    }";
     license = lib.licenses.gpl3Only;
     maintainers = lib.teams.lomiri.members ++ (with lib.maintainers; [ ilyakooo0 ]);
   };
