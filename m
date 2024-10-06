From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] nixos/tests/searx: cleanup
Date: Sun, 06 Oct 2024 02:01:21 +0000
Message-ID: <346777.patch.f9f2048d7b7a@nixpkgs.nixlore.dev>
In-Reply-To: <346777@nixpkgs.nixlore.dev>
References: <346777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346777/commits/f9f2048d7b7abcaa13de859b741ddb3035a9d007
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/searx.nix | 26 ++++++++------------------
 1 file changed, 8 insertions(+), 18 deletions(-)

diff --git a/nixos/tests/searx.nix b/nixos/tests/searx.nix
index 0008424f068b..80fe82159500 100644
--- a/nixos/tests/searx.nix
+++ b/nixos/tests/searx.nix
@@ -39,19 +39,16 @@
 
   # fancy setup: run in uWSGI and use nginx as proxy
   nodes.fancy =
-    { config, ... }:
+    { config, lib, ... }:
     {
       services.searx = {
         enable = true;
         # searx refuses to run if unchanged
         settings.server.secret_key = "somesecret";
 
-        runInUwsgi = true;
+        configureNginx = true;
+        domain = "localhost";
         uwsgiConfig = {
-          # serve using the uwsgi protocol
-          socket = "/run/searx/uwsgi.sock";
-          chmod-socket = "660";
-
           # use /searx as url "mountpoint"
           mount = "/searx=searx.webapp:application";
           module = "";
@@ -59,19 +56,12 @@
         };
       };
 
-      # use nginx as reverse proxy
-      services.nginx.enable = true;
-      services.nginx.virtualHosts.localhost = {
-        locations."/searx".extraConfig = ''
-          include ${pkgs.nginx}/conf/uwsgi_params;
-          uwsgi_pass unix:/run/searx/uwsgi.sock;
-        '';
-        locations."/searx/static/".alias = "${config.services.searx.package}/share/static/";
+      services.nginx.virtualHosts.${config.services.searx.domain} = {
+        locations = {
+          "/static/" = lib.mkForce { };
+          "/searx/static/".alias = "${config.services.searx.package}/share/static/";
+        };
       };
-
-      # allow nginx access to the searx socket
-      users.users.nginx.extraGroups = [ "searx" ];
-
     };
 
   testScript = ''
