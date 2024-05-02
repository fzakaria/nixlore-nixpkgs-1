From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libaccounts-glib: fix update script
Date: Thu, 02 May 2024 17:41:40 +0000
Message-ID: <308573.patch.dd6ecb3f4027@nixpkgs.nixlore.dev>
In-Reply-To: <308573@nixpkgs.nixlore.dev>
References: <308573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308573/commits/dd6ecb3f402743e6092066699217c7e37066449e
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libaccounts-glib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libaccounts-glib/default.nix b/pkgs/development/libraries/libaccounts-glib/default.nix
index 310d13c978b3..cfac6c97ac74 100644
--- a/pkgs/development/libraries/libaccounts-glib/default.nix
+++ b/pkgs/development/libraries/libaccounts-glib/default.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
   ];
 
   passthru.updateScript = gitUpdater {
-    rev = "VERSION_";
+    rev-prefix = "VERSION_";
   };
 
   meta = with lib; {
