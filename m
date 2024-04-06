From: =?utf-8?q?Jozef_Holl=C3=BD?= <1708197+j2ghz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/nzbget: add option to override package
Date: Sat, 06 Apr 2024 22:33:54 +0000
Message-ID: <302204.patch.e8a9775a6167@nixpkgs.nixlore.dev>
In-Reply-To: <302204@nixpkgs.nixlore.dev>
References: <302204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302204/commits/e8a9775a6167736009a3bd255c8db7a56cfadb70
X-GitHub-Login: j2ghz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nzbget.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/nzbget.nix b/nixos/modules/services/misc/nzbget.nix
index d02fda62fa4f..6b1dc8a159d8 100644
--- a/nixos/modules/services/misc/nzbget.nix
+++ b/nixos/modules/services/misc/nzbget.nix
@@ -4,7 +4,7 @@ with lib;
 
 let
   cfg = config.services.nzbget;
-  pkg = pkgs.nzbget;
+  pkg = cfg.package;
   stateDir = "/var/lib/nzbget";
   configFile = "${stateDir}/nzbget.conf";
   configOpts = concatStringsSep " " (mapAttrsToList (name: value: "-o ${name}=${escapeShellArg (toStr value)}") cfg.settings);
@@ -51,6 +51,8 @@ in
           MainDir = "/data";
         };
       };
+
+      package = mkPackageOption pkgs "nzbget" { };
     };
   };
 
