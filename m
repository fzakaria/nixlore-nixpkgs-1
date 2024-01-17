From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.starline: exclude from bulk updates
Date: Wed, 17 Jan 2024 02:33:14 +0000
Message-ID: <281442.patch.66212da3485b@nixpkgs.nixlore.dev>
In-Reply-To: <281442@nixpkgs.nixlore.dev>
References: <281442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281442/commits/66212da3485b344f9c781b86bfdd207e94d832ec
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They would upgrade to the yanked 0.2.0 release.
This should be reverted after the next starline bump.
---
 pkgs/development/python-modules/starline/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/starline/default.nix b/pkgs/development/python-modules/starline/default.nix
index cdaca053ee1d..0496aad83261 100644
--- a/pkgs/development/python-modules/starline/default.nix
+++ b/pkgs/development/python-modules/starline/default.nix
@@ -41,6 +41,9 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "starline" ];
 
+  # https://github.com/Anonym-tsk/starline/issues/4
+  passthru.skipBulkUpdate = true;
+
   meta = with lib; {
     description = "Unofficial python library for StarLine API";
     homepage = "https://github.com/Anonym-tsk/starline";
