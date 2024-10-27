From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] fixup! nixos/swapspace: init module
Date: Sun, 27 Oct 2024 15:04:15 +0000
Message-ID: <351681.patch.85fa07be2577@nixpkgs.nixlore.dev>
In-Reply-To: <351681@nixpkgs.nixlore.dev>
References: <351681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351681/commits/85fa07be2577c58dc419a0c5e7d3cb5eb9a27d95
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/system/swapspace.nix | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/system/swapspace.nix b/nixos/modules/services/system/swapspace.nix
index aa8bb76e53b2..9dfea492cd67 100644
--- a/nixos/modules/services/system/swapspace.nix
+++ b/nixos/modules/services/system/swapspace.nix
@@ -96,16 +96,7 @@ in
     environment.systemPackages = [ cfg.package ];
     systemd.packages = [ cfg.package ];
     systemd.services.swapspace = {
-      after = [
-        "local-fs.target"
-        "swap.target"
-      ];
-      requires = [
-        "local-fs.target"
-        "swap.target"
-      ];
       wantedBy = [ "multi-user.target" ];
-      description = "Swapspace, a dynamic swap space manager";
       serviceConfig = {
         ExecStart = [
           ""
@@ -113,7 +104,11 @@ in
         ];
       };
     };
-    systemd.tmpfiles.rules = [ "d '${cfg.settings.swappath}' 0700 - - - - " ];
+    systemd.tmpfiles.settings.swapspace = {
+      ${cfg.settings.swappath}.d = {
+        mode = "0700";
+      };
+    };
   };
 
   meta = {
