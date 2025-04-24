From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] domination: add updateScript
Date: Thu, 24 Apr 2025 22:35:57 +0000
Message-ID: <401577.patch.daf56d1cffa5@nixpkgs.nixlore.dev>
In-Reply-To: <401577@nixpkgs.nixlore.dev>
References: <401577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401577/commits/daf56d1cffa5e55befc58496c077e91b2d11c9a6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a3050a7481f33d1274c85c5a71c0df75283a7746)
---
 pkgs/by-name/do/domination/package.nix | 2 ++
 pkgs/by-name/do/domination/update.tcl  | 8 ++++++++
 2 files changed, 10 insertions(+)
 create mode 100755 pkgs/by-name/do/domination/update.tcl

diff --git a/pkgs/by-name/do/domination/package.nix b/pkgs/by-name/do/domination/package.nix
index 4b236657ba25..d4c515088917 100644
--- a/pkgs/by-name/do/domination/package.nix
+++ b/pkgs/by-name/do/domination/package.nix
@@ -96,6 +96,8 @@ stdenv.mkDerivation {
     domination-starts = nixosTests.domination;
   };
 
+  passthru.updateScript = ./update.tcl;
+
   meta = with lib; {
     homepage = "https://domination.sourceforge.net/";
     downloadPage = "https://domination.sourceforge.net/download.shtml";
diff --git a/pkgs/by-name/do/domination/update.tcl b/pkgs/by-name/do/domination/update.tcl
new file mode 100755
index 000000000000..3df285bd29b8
--- /dev/null
+++ b/pkgs/by-name/do/domination/update.tcl
@@ -0,0 +1,8 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i tclsh -p tcl common-updater-scripts curl
+
+set changelog_url https://sourceforge.net/p/domination/code/HEAD/tree/Domination/ChangeLog.txt?format=raw
+
+set changelog [exec -ignorestderr curl -Ls $changelog_url]
+regexp {(\d+(\.\d+)*) \(\d+\.\d+\.\d+\) \(svn rev (\d+)\)} $changelog _ version _ rev
+exec -ignorestderr update-source-version domination $version --rev=$rev
