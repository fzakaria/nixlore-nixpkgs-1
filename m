From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.beziers: add update script
Date: Fri, 26 Jul 2024 06:26:54 +0000
Message-ID: <330084.patch.ba86177a6857@nixpkgs.nixlore.dev>
In-Reply-To: <330084@nixpkgs.nixlore.dev>
References: <330084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330084/commits/ba86177a685727449e3c75909e3d5bbb67f58f6c
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/beziers/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/beziers/default.nix b/pkgs/development/python-modules/beziers/default.nix
index e132936a1c39..d668d34ac6ff 100644
--- a/pkgs/development/python-modules/beziers/default.nix
+++ b/pkgs/development/python-modules/beziers/default.nix
@@ -6,6 +6,7 @@
   matplotlib,
   pyclipper,
   unittestCheckHook,
+  gitUpdater,
 }:
 
 buildPythonPackage rec {
@@ -35,6 +36,8 @@ buildPythonPackage rec {
     "-v"
   ];
 
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
   meta = with lib; {
     description = "Python library for manipulating Bezier curves and paths in fonts";
     homepage = "https://github.com/simoncozens/beziers.py";
