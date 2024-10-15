From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] Revert "mycli: disable checking to fix build"
Date: Tue, 15 Oct 2024 16:45:58 +0000
Message-ID: <348827.patch.eb8c84f81431@nixpkgs.nixlore.dev>
In-Reply-To: <348827@nixpkgs.nixlore.dev>
References: <348827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348827/commits/eb8c84f81431833d95395e8218862524c4eeaf5d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit f12c5fd4b8454954a8d03874b8b4d7214c9ca800.
The tests were broken because paramiko couldn't be imported, which was
fixed by 50d865aa192645e10064173422b394a12aecdfea.
---
 pkgs/tools/admin/mycli/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/tools/admin/mycli/default.nix b/pkgs/tools/admin/mycli/default.nix
index 73b24698ff6b..4d3e320bee0a 100644
--- a/pkgs/tools/admin/mycli/default.nix
+++ b/pkgs/tools/admin/mycli/default.nix
@@ -38,9 +38,6 @@ buildPythonApplication rec {
     export LC_ALL="en_US.UTF-8"
   '';
 
-  # fails at checkphase due to the below test paths
-  # disabling it specifically does not work, so we disable checking altogether
-  doCheck = false;
   disabledTestPaths = [
     "mycli/packages/paramiko_stub/__init__.py"
   ];
