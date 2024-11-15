From: "Gautier DI FOLCO" <gautier.difolco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/minidlna: add package option
Date: Fri, 15 Nov 2024 07:45:06 +0000
Message-ID: <356092.patch.f26a671e27b5@nixpkgs.nixlore.dev>
In-Reply-To: <356092@nixpkgs.nixlore.dev>
References: <356092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356092/commits/f26a671e27b5e570d88c0d79ebe38c9c00469581
X-GitHub-Login: mmkaram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/minidlna.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/minidlna.nix b/nixos/modules/services/networking/minidlna.nix
index 7f3e63dd055a..caebb3f08fc2 100644
--- a/nixos/modules/services/networking/minidlna.nix
+++ b/nixos/modules/services/networking/minidlna.nix
@@ -21,6 +21,8 @@ in
     '';
   };
 
+  options.services.minidlna.package = lib.mkPackageOption pkgs "minidlna" { };
+
   options.services.minidlna.openFirewall = mkOption {
     type = types.bool;
     default = false;
@@ -141,7 +143,7 @@ in
         CacheDirectory = "minidlna";
         RuntimeDirectory = "minidlna";
         PIDFile = "/run/minidlna/pid";
-        ExecStart = "${pkgs.minidlna}/sbin/minidlnad -S -P /run/minidlna/pid -f ${settingsFile}";
+        ExecStart = "${lib.getExe cfg.package} -S -P /run/minidlna/pid -f ${settingsFile}";
       };
     };
   };
