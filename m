From: "DCsunset" <DCsunset@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] nixos/gotify-server: add package option
Date: Wed, 31 Jul 2024 14:23:28 +0000
Message-ID: <331306.patch.e1ced8b12c3b@nixpkgs.nixlore.dev>
In-Reply-To: <331306@nixpkgs.nixlore.dev>
References: <331306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331306/commits/e1ced8b12c3be230bf9e23e42e330e0133a4f512
X-GitHub-Login: joscha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/gotify-server.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/gotify-server.nix b/nixos/modules/services/web-apps/gotify-server.nix
index ca64f43c597f..a310ced5325a 100644
--- a/nixos/modules/services/web-apps/gotify-server.nix
+++ b/nixos/modules/services/web-apps/gotify-server.nix
@@ -12,6 +12,8 @@ in
   options.services.gotify = {
     enable = lib.mkEnableOption "Gotify webserver";
 
+    package = lib.mkPackageOption pkgs "gotify-server" { };
+
     port = lib.mkOption {
       type = lib.types.port;
       description = ''
@@ -44,7 +46,7 @@ in
         StateDirectory = cfg.stateDirectoryName;
         Restart = "always";
         DynamicUser = true;
-        ExecStart = "${pkgs.gotify-server}/bin/server";
+        ExecStart = lib.getExe cfg.package;
       };
     };
   };
