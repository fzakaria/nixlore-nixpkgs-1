From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] recon-ng: use replaceVars instead of substituteAll
Date: Wed, 26 Mar 2025 10:33:59 +0000
Message-ID: <393361.patch.96a488a0de74@nixpkgs.nixlore.dev>
In-Reply-To: <393361@nixpkgs.nixlore.dev>
References: <393361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393361/commits/96a488a0de74c08b56f874d33ee31ed8eacb0c25
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/recon-ng/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/recon-ng/package.nix b/pkgs/by-name/re/recon-ng/package.nix
index 03aed8ec2638..1a08b38e3462 100644
--- a/pkgs/by-name/re/recon-ng/package.nix
+++ b/pkgs/by-name/re/recon-ng/package.nix
@@ -2,7 +2,7 @@
   lib,
   fetchFromGitHub,
   python3,
-  substituteAll,
+  replaceVars,
   fetchpatch,
 }:
 python3.pkgs.buildPythonApplication rec {
@@ -49,8 +49,7 @@ python3.pkgs.buildPythonApplication rec {
 
   postPatch =
     let
-      setup = substituteAll {
-        src = ./setup.py;
+      setup = replaceVars ./setup.py {
         inherit pname version;
       };
     in
