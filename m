From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] xonotic: set pname and version
Date: Mon, 02 Dec 2024 23:20:23 +0000
Message-ID: <361250.patch.2f46896cb8fd@nixpkgs.nixlore.dev>
In-Reply-To: <361250@nixpkgs.nixlore.dev>
References: <361250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361250/commits/2f46896cb8fd4521e45025d30d1af91951eb86fb
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/xonotic/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/games/xonotic/default.nix b/pkgs/games/xonotic/default.nix
index c3356cc254e4..3977f87f8e93 100644
--- a/pkgs/games/xonotic/default.nix
+++ b/pkgs/games/xonotic/default.nix
@@ -158,18 +158,16 @@ in rec {
       rm -rf $(ls | grep -v "^data$" | grep -v "^key_0.d0pk$")
     '';
     meta.hydraPlatforms = [];
-    passthru.version = version;
+    inherit version pname;
   };
 
   xonotic = runCommand "xonotic${variant}-${version}" {
-    inherit xonotic-unwrapped;
+    inherit xonotic-unwrapped version;
+    pname = "${pname}${variant}";
     nativeBuildInputs = [ makeWrapper copyDesktopItems ];
     desktopItems = [ desktopItem ];
-    passthru = {
-      inherit version;
-      meta = meta // {
-        hydraPlatforms = [];
-      };
+    meta = meta // {
+      hydraPlatforms = [];
     };
   } (''
     mkdir -p $out/bin
