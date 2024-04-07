From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python-qt: switch to libsForQt5.callPackage
Date: Sun, 07 Apr 2024 14:17:41 +0000
Message-ID: <302361.patch.7246b5035cfa@nixpkgs.nixlore.dev>
In-Reply-To: <302361@nixpkgs.nixlore.dev>
References: <302361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302361/commits/7246b5035cfabc26b9fa7fb9eaad94527457311a
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8b7405dad54e..dd13393cf3f3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24095,9 +24095,7 @@ with pkgs;
 
   pylode = callPackage ../misc/pylode { };
 
-  python-qt = callPackage ../development/libraries/python-qt {
-    inherit (qt5) qmake qttools qtwebengine qtxmlpatterns;
-  };
+  python-qt = libsForQt5.callPackage ../development/libraries/python-qt { };
 
   pyotherside = libsForQt5.callPackage ../development/libraries/pyotherside { };
 
