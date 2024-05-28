From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modules/nebula: Become maintainer and make some minor tweaks
Date: Tue, 28 May 2024 15:33:55 +0000
Message-ID: <315388.patch.5df4cc5d1358@nixpkgs.nixlore.dev>
In-Reply-To: <315388@nixpkgs.nixlore.dev>
References: <315388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315388/commits/5df4cc5d1358e1e6a79d4aba99c8a2aeaf3b28d6
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nebula.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
index 12743329ff59..0183a6dbbe2d 100644
--- a/nixos/modules/services/networking/nebula.nix
+++ b/nixos/modules/services/networking/nebula.nix
@@ -61,12 +61,18 @@ let
 
   resolveFinalPort =
     netCfg:
-    if netCfg.listen.port == null then
-      if (netCfg.isLighthouse || netCfg.isRelay) then 4242 else 0
+    if (netCfg.listen.port != null) then
+      netCfg.listen.port
+    else if (netCfg.isLighthouse || netCfg.isRelay) then
+      4242
     else
-      netCfg.listen.port;
+      0;
 in
 {
+  # Maintainers
+
+  meta.maintainers = with lib.maintainers; [ pandapip1 ];
+
   # Interface
 
   options = {
