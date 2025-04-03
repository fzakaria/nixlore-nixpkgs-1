From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/gancio: make cli easier to use
Date: Thu, 03 Apr 2025 11:54:38 +0000
Message-ID: <395737.patch.c5eb4441b9a3@nixpkgs.nixlore.dev>
In-Reply-To: <395737@nixpkgs.nixlore.dev>
References: <395737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395737/commits/c5eb4441b9a33dac873a17a4e98a5bf9339a7007
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/gancio.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
index a1ec26e2b247..e99b689012a6 100644
--- a/nixos/modules/services/web-apps/gancio.nix
+++ b/nixos/modules/services/web-apps/gancio.nix
@@ -171,7 +171,16 @@ in
   };
 
   config = mkIf cfg.enable {
-    environment.systemPackages = [ cfg.package ];
+    environment.systemPackages = [
+      (pkgs.runCommand "gancio" { } ''
+        mkdir -p $out/bin
+        echo "#!${pkgs.runtimeShell}
+          cd /var/lib/gancio/
+          exec ${lib.getExe cfg.package} ''${1:---help}
+        " > $out/bin/gancio
+        chmod +x $out/bin/gancio
+      '')
+    ];
 
     users.users.gancio = lib.mkIf (cfg.user == "gancio") {
       isSystemUser = true;
