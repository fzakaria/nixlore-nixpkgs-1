From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/dwm-status: run with --quiet
Date: Tue, 27 May 2025 17:03:07 +0000
Message-ID: <411463.patch.798d6e76cfa8@nixpkgs.nixlore.dev>
In-Reply-To: <411463@nixpkgs.nixlore.dev>
References: <411463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411463/commits/798d6e76cfa80ddc9d971921e7949b9aaf4bd2fe
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/dwm-status.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/dwm-status.nix b/nixos/modules/services/misc/dwm-status.nix
index ce2fc4249314..f0df70051d48 100644
--- a/nixos/modules/services/misc/dwm-status.nix
+++ b/nixos/modules/services/misc/dwm-status.nix
@@ -69,7 +69,7 @@ in
       wantedBy = [ "graphical-session.target" ];
       partOf = [ "graphical-session.target" ];
 
-      serviceConfig.ExecStart = "${cfg.package}/bin/dwm-status ${configFile}";
+      serviceConfig.ExecStart = "${cfg.package}/bin/dwm-status ${configFile} --quiet";
     };
 
   };
