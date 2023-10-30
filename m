From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.bork: Add basic import checks
Date: Mon, 30 Oct 2023 23:10:16 +0000
Message-ID: <264473.patch.39c5c4e3d2a6@nixpkgs.nixlore.dev>
In-Reply-To: <264473@nixpkgs.nixlore.dev>
References: <264473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264473/commits/39c5c4e3d2a693ee316891b3777c1613f08b643d
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bork/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/bork/default.nix b/pkgs/development/python-modules/bork/default.nix
index 1cb55e925a4f..5cd247cf2872 100644
--- a/pkgs/development/python-modules/bork/default.nix
+++ b/pkgs/development/python-modules/bork/default.nix
@@ -33,6 +33,12 @@ buildPythonPackage rec {
     wheel
   ];
 
+  pythonImportsCheck = [
+    "bork"
+    "bork.api"
+    "bork.cli"
+  ];
+
   meta = with lib; {
     description = "Python build and release management tool";
     homepage = "https://github.com/duckinator/bork";
