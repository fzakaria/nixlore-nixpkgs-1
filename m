From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openmolcas: fix shebangs in python scripts
Date: Mon, 04 Nov 2024 13:18:40 +0000
Message-ID: <353641.patch.fa58667f93ac@nixpkgs.nixlore.dev>
In-Reply-To: <353641@nixpkgs.nixlore.dev>
References: <353641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353641/commits/fa58667f93ac8784d675618123b5d919ac0d0886
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

patchShebangs replaces the shebang with the bare python
interpreter, but not with our defined environment.

This patch fixes the shebang manually and restores function
of all python scripts in $out/bin
---
 pkgs/applications/science/chemistry/openmolcas/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/chemistry/openmolcas/default.nix b/pkgs/applications/science/chemistry/openmolcas/default.nix
index f3687a64d599..ed3f74e7656a 100644
--- a/pkgs/applications/science/chemistry/openmolcas/default.nix
+++ b/pkgs/applications/science/chemistry/openmolcas/default.nix
@@ -159,9 +159,10 @@ stdenv.mkDerivation rec {
   noAuditTmpdir = true;
 
   postFixup = ''
-    # Wrong store path in shebang (no Python pkgs), force re-patching
-    sed -i "1s:/.*:/usr/bin/env python:" $out/bin/pymolcas
-    patchShebangs $out/bin
+    # Wrong store path in shebang (bare Python, no Python pkgs), force manual re-patching
+    for exe in $(find $out/bin/ -type f -name "*.py"); do
+      sed -i "1s:.*:#!${python}/bin/python:" "$exe"
+    done
 
     wrapProgram $out/bin/pymolcas --set MOLCAS $out
   '';
