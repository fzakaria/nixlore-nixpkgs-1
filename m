From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] igvm-tooling: fix update script
Date: Tue, 24 Sep 2024 11:17:21 +0000
Message-ID: <344190.patch.89645fb7dfe7@nixpkgs.nixlore.dev>
In-Reply-To: <344190@nixpkgs.nixlore.dev>
References: <344190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344190/commits/89645fb7dfe7935bb856b255fadaabdb1d716f43
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ig/igvm-tooling/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ig/igvm-tooling/package.nix b/pkgs/by-name/ig/igvm-tooling/package.nix
index 557bcee8aa0d..05629f538466 100644
--- a/pkgs/by-name/ig/igvm-tooling/package.nix
+++ b/pkgs/by-name/ig/igvm-tooling/package.nix
@@ -5,7 +5,7 @@
   fetchpatch,
   which,
   acpica-tools,
-  nix-update-script,
+  unstableGitUpdater,
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -62,7 +62,9 @@ python3.pkgs.buildPythonApplication rec {
     find $out/share/igvm-tooling/acpi -name "*.dsl" -exec iasl -f {} \;
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = unstableGitUpdater {
+    tagPrefix = "igvm-";
+  };
 
   meta = {
     description = "IGVM Image Generator";
