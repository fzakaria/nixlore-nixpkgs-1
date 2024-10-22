From: "Amelia Hamilton" <AmeliaHamilton@outlook.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] adding nginx options to rutorrent
Date: Tue, 22 Oct 2024 11:41:30 +0000
Message-ID: <350465.patch.df2e095b3b88@nixpkgs.nixlore.dev>
In-Reply-To: <350465@nixpkgs.nixlore.dev>
References: <350465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350465/commits/df2e095b3b88550145c8c528cfae1b72cf51ced9
X-GitHub-Login: OnMoGa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/rutorrent.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/web-apps/rutorrent.nix b/nixos/modules/services/web-apps/rutorrent.nix
index e6ee43113a03..e6af74953260 100644
--- a/nixos/modules/services/web-apps/rutorrent.nix
+++ b/nixos/modules/services/web-apps/rutorrent.nix
@@ -105,6 +105,14 @@ in {
             Warning: This allow to run arbitrary commands, as the rtorrent user, so make sure to use authentification. The simplest way would be to use the <literal>services.nginx.virtualHosts.&lt;name&gt;.basicAuth</literal> option.
           '';
         };
+
+        extraConfig = mkOption {
+          type = types.lines;
+          default = "";
+          description = lib.mdDoc ''
+            These lines go to the end of the vhost verbatim.
+          '';
+        };
       };
     };
   };
@@ -262,6 +270,7 @@ in {
             enable = true;
             virtualHosts = {
               ${cfg.hostName} = {
+                extraConfig = cfg.nginx.extraConfig;
                 root = cfg.dataDir;
                 locations = {
                   "~ [^/]\.php(/|$)" = {
