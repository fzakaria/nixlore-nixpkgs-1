From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] wrap-qt6-apps-hook: check if qtwayland is available on hostPlatform
Date: Wed, 07 Aug 2024 14:55:00 +0000
Message-ID: <333012.patch.ae748e638d9d@nixpkgs.nixlore.dev>
In-Reply-To: <333012@nixpkgs.nixlore.dev>
References: <333012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333012/commits/ae748e638d9d9914805675c3b9ee2cfc5aa0e040
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
index aba9961def7c..c1ecd484cb94 100644
--- a/pkgs/development/libraries/qt-6/default.nix
+++ b/pkgs/development/libraries/qt-6/default.nix
@@ -182,7 +182,7 @@ let
           {
             name = "wrap-qt6-apps-hook";
             propagatedBuildInputs = [ qtbase.dev makeBinaryWrapper ]
-              ++ lib.optional (lib.meta.availableOn stdenv.targetPlatform qtwayland) qtwayland.dev;
+              ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform qtwayland) qtwayland.dev;
           } ./hooks/wrap-qt-apps-hook.sh)
         { };
 
