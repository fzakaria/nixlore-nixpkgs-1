From: "Psentee" <psentee@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hplip: download plugin from openprinting.org mirror
Date: Thu, 20 Mar 2025 09:57:13 +0000
Message-ID: <391529.patch.2b184c1deab6@nixpkgs.nixlore.dev>
In-Reply-To: <391529@nixpkgs.nixlore.dev>
References: <391529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391529/commits/2b184c1deab66828968fc9b0f5706cd36da575df
X-GitHub-Login: psentee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hp/hplip/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/hp/hplip/package.nix b/pkgs/by-name/hp/hplip/package.nix
index 78fe2bb713a9..73bfefc09a8e 100644
--- a/pkgs/by-name/hp/hplip/package.nix
+++ b/pkgs/by-name/hp/hplip/package.nix
@@ -43,12 +43,8 @@ let
   };
 
   plugin = fetchurl {
-    url = "https://developers.hp.com/sites/default/files/${pname}-${version}-plugin.run";
+    url = "https://www.openprinting.org/download/printdriver/auxfiles/HP/plugins/${pname}-${version}-plugin.run";
     hash = "sha256-Hzxr3SVmGoouGBU2VdbwbwKMHZwwjWnI7P13Z6LQxao=";
-    curlOptsList = [
-      "--user-agent"
-      "Mozilla/5.0 (X11; Linux x86_64; rv:136.0)"
-    ];
   };
 
   hplipState = replaceVars ./hplip.state {
