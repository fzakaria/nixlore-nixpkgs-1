From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.pivy: enable pythonImportsCheck
Date: Wed, 25 Sep 2024 16:27:34 +0000
Message-ID: <344470.patch.0137e787c813@nixpkgs.nixlore.dev>
In-Reply-To: <344470@nixpkgs.nixlore.dev>
References: <344470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344470/commits/0137e787c8138a2d07053f800d835de2808d4750
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pivy/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pivy/default.nix b/pkgs/development/python-modules/pivy/default.nix
index 97c1991325ac..471aa322d1bf 100644
--- a/pkgs/development/python-modules/pivy/default.nix
+++ b/pkgs/development/python-modules/pivy/default.nix
@@ -63,6 +63,8 @@ buildPythonPackage rec {
       \$'{Coin_INCLUDE_DIR}'\;\$'{SoQt_INCLUDE_DIRS}'
   '';
 
+  pythonImportsCheck = [ "pivy" ];
+
   meta = with lib; {
     homepage = "https://github.com/coin3d/pivy/";
     description = "Python binding for Coin";
