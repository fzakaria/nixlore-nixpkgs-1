From: "Noah Markert" <RamReso@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mission-planner: added updateScript
Date: Wed, 02 Oct 2024 19:05:01 +0000
Message-ID: <346000.patch.da8c777f09e9@nixpkgs.nixlore.dev>
In-Reply-To: <346000@nixpkgs.nixlore.dev>
References: <346000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346000/commits/da8c777f09e9df0d7d4ab262843f707c974ca860
X-GitHub-Login: RamReso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/robotics/mission-planner/default.nix             | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/robotics/mission-planner/default.nix b/pkgs/applications/science/robotics/mission-planner/default.nix
index 9386e1f8f5d2..bd8ac9ed4b97 100644
--- a/pkgs/applications/science/robotics/mission-planner/default.nix
+++ b/pkgs/applications/science/robotics/mission-planner/default.nix
@@ -1,4 +1,5 @@
-{ lib, stdenv, fetchurl, makeDesktopItem, makeWrapper, unzip, mono }:
+{ lib, stdenv, fetchurl, makeDesktopItem, makeWrapper, unzip, mono, gitUpdater
+}:
 
 let
   pname = "mission-planner";
@@ -45,6 +46,8 @@ in stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru.updateScript = gitUpdater { };
+
   meta = with lib; {
     description = "ArduPilot ground station";
     mainProgram = "mission-planner";
