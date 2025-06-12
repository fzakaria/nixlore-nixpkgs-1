From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pygame-ce: add updateScript
Date: Thu, 12 Jun 2025 22:11:31 +0000
Message-ID: <416272.patch.d99ec37e3da9@nixpkgs.nixlore.dev>
In-Reply-To: <416272@nixpkgs.nixlore.dev>
References: <416272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416272/commits/d99ec37e3da97fafc61b2b5600fda99294cd56b0
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygame-ce/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pygame-ce/default.nix b/pkgs/development/python-modules/pygame-ce/default.nix
index c677b9a4654a..bd60c9672220 100644
--- a/pkgs/development/python-modules/pygame-ce/default.nix
+++ b/pkgs/development/python-modules/pygame-ce/default.nix
@@ -12,6 +12,7 @@
   ninja,
   meson-python,
   pyproject-metadata,
+  nix-update-script,
 
   fontconfig,
   freetype,
@@ -158,6 +159,8 @@ buildPythonPackage rec {
     "pygame.version"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   passthru.tests = {
     inherit pygame-gui;
   };
