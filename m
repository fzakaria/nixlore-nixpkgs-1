From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] pythonPackages.meep: remove openssh from checkInputs
Date: Sat, 26 Oct 2024 15:54:32 +0000
Message-ID: <351473.patch.b8b2c84dda84@nixpkgs.nixlore.dev>
In-Reply-To: <351473@nixpkgs.nixlore.dev>
References: <351473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351473/commits/b8b2c84dda8499acd16fdd8010ebcf5173247238
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is taken care of by mpiCheckPhaseHook
---
 pkgs/development/python-modules/meep/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/meep/default.nix b/pkgs/development/python-modules/meep/default.nix
index d034595d03e4..8a64d2276c17 100644
--- a/pkgs/development/python-modules/meep/default.nix
+++ b/pkgs/development/python-modules/meep/default.nix
@@ -18,7 +18,6 @@
   harminv,
   libctl,
   libGDSII,
-  openssh,
   guile,
   python,
   numpy,
@@ -125,7 +124,6 @@ buildPythonPackage rec {
   doCheck = true;
   nativeCheckInputs = [
     mpiCheckPhaseHook
-    openssh
   ];
   checkPhase = ''
     runHook preCheck
