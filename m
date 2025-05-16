From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.gym: explicitly use dummy videodriver in checkPhase
Date: Fri, 16 May 2025 21:16:20 +0000
Message-ID: <407732.patch.070f2a033686@nixpkgs.nixlore.dev>
In-Reply-To: <407732@nixpkgs.nixlore.dev>
References: <407732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407732/commits/070f2a0336860fff31e3d8962695ccf5e1452a24
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/development/python-modules/gym/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/gym/default.nix b/pkgs/development/python-modules/gym/default.nix
index d93d392314fb..8e9f227bb6ee 100644
--- a/pkgs/development/python-modules/gym/default.nix
+++ b/pkgs/development/python-modules/gym/default.nix
@@ -74,6 +74,10 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  preCheck = ''
+    export SDL_VIDEODRIVER=dummy
+  '';
+
   disabledTests =
     [
       # TypeError: Converting from sequence to b2Vec2, expected int/float arguments index 0
