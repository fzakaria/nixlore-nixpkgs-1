From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] python3Packages.gym: explicitly use dummy videodriver in checkPhase
Date: Wed, 21 May 2025 18:22:07 +0000
Message-ID: <409503.patch.419efe965b4a@nixpkgs.nixlore.dev>
In-Reply-To: <409503@nixpkgs.nixlore.dev>
References: <409503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409503/commits/419efe965b4ad3e79d436214f667f15a6b1a4a91
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
(cherry picked from commit 070f2a0336860fff31e3d8962695ccf5e1452a24)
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
