From: "Sergei Zimmerman" <xokdvium@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openmvs: remove redundant check phase
Date: Tue, 10 Jun 2025 22:42:32 +0000
Message-ID: <415713.patch.2720a8b344d0@nixpkgs.nixlore.dev>
In-Reply-To: <415713@nixpkgs.nixlore.dev>
References: <415713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415713/commits/2720a8b344d078d5d6d8d141b3dc1282ed030c1a
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`test` target is already built by the stdenv's checkPhase.
---
 pkgs/applications/science/misc/openmvs/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/applications/science/misc/openmvs/default.nix b/pkgs/applications/science/misc/openmvs/default.nix
index de972e4392a2..2832a52e5dc4 100644
--- a/pkgs/applications/science/misc/openmvs/default.nix
+++ b/pkgs/applications/science/misc/openmvs/default.nix
@@ -68,11 +68,6 @@ stdenv.mkDerivation rec {
   '';
 
   doCheck = true;
-  checkPhase = ''
-    runHook preCheck
-    ctest
-    runHook postCheck
-  '';
 
   meta = {
     description = "Open Multi-View Stereo reconstruction library";
