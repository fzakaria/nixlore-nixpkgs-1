From: "Gautier DI FOLCO" <gautier.difolco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/minidlna: add package option
Date: Tue, 01 Oct 2024 20:25:00 +0000
Message-ID: <345770.patch.5970720f1cad@nixpkgs.nixlore.dev>
In-Reply-To: <345770@nixpkgs.nixlore.dev>
References: <345770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345770/commits/5970720f1cadf2d0c6ef665ad7f673c2e919bce3
X-GitHub-Login: blackheaven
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
