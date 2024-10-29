From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.pygame-ce: passthru pygame-gui as test
Date: Tue, 29 Oct 2024 17:45:25 +0000
Message-ID: <352150.patch.00e678698668@nixpkgs.nixlore.dev>
In-Reply-To: <352150@nixpkgs.nixlore.dev>
References: <352150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352150/commits/00e6786986688e5768e26eb2030cc612e04caa79
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygame-ce/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/pygame-ce/default.nix b/pkgs/development/python-modules/pygame-ce/default.nix
index 660452bde665..80c0d153b72d 100644
--- a/pkgs/development/python-modules/pygame-ce/default.nix
+++ b/pkgs/development/python-modules/pygame-ce/default.nix
@@ -24,6 +24,8 @@
   SDL2_mixer,
   SDL2_ttf,
   numpy,
+
+  pygame-gui,
 }:
 
 buildPythonPackage rec {
@@ -151,6 +153,10 @@ buildPythonPackage rec {
     "pygame.version"
   ];
 
+  passthru.tests = {
+    inherit pygame-gui;
+  };
+
   meta = {
     description = "Pygame Community Edition (CE) - library for multimedia application built on SDL";
     homepage = "https://pyga.me/";
