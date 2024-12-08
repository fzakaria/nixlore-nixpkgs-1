From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/logrotate: add package to the environment
Date: Sun, 08 Dec 2024 07:15:16 +0000
Message-ID: <363103.patch.a560be1b5f47@nixpkgs.nixlore.dev>
In-Reply-To: <363103@nixpkgs.nixlore.dev>
References: <363103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363103/commits/a560be1b5f470028540013b2dfb0e41aeb055a56
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/logging/logrotate.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
index 07b6eabf2c83..ea9333de9f7e 100644
--- a/nixos/modules/services/logging/logrotate.nix
+++ b/nixos/modules/services/logging/logrotate.nix
@@ -240,11 +240,12 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ pkgs.logrotate ];
     systemd.services.logrotate = {
       description = "Logrotate Service";
       documentation = [
         "man:logrotate(8)"
-        "man:logrotate(5)"
+        "man:logrotate.conf(5)"
       ];
       startAt = "hourly";
 
