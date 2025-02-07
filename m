From: "Yannick Markus" <ym@ymarkus.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bookstack: expose theme folder to dataDir
Date: Fri, 07 Feb 2025 10:34:49 +0000
Message-ID: <380048.patch.4a09a3dc49c7@nixpkgs.nixlore.dev>
In-Reply-To: <380048@nixpkgs.nixlore.dev>
References: <380048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380048/commits/4a09a3dc49c768860d38bdcf7426929a55e1e471
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/bookstack/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/bookstack/default.nix b/pkgs/servers/web-apps/bookstack/default.nix
index f52cc3c3ef0e..05784bdc360a 100644
--- a/pkgs/servers/web-apps/bookstack/default.nix
+++ b/pkgs/servers/web-apps/bookstack/default.nix
@@ -17,10 +17,11 @@ let
         installPhase =
           attrs.installPhase
           + ''
-            rm -R $out/storage $out/public/uploads
+            rm -R $out/storage $out/public/uploads $out/themes
             ln -s ${dataDir}/.env $out/.env
             ln -s ${dataDir}/storage $out/storage
             ln -s ${dataDir}/public/uploads $out/public/uploads
+            ln -s ${dataDir}/themes $out/themes
           '';
       });
 
