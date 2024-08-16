From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/firefox: dedupe identically nativeMessageHosts packages
Date: Fri, 16 Aug 2024 22:09:51 +0000
Message-ID: <335253.patch.18135de79a96@nixpkgs.nixlore.dev>
In-Reply-To: <335253@nixpkgs.nixlore.dev>
References: <335253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335253/commits/18135de79a9630f01c1df91865e3fd06ff954cdd
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/firefox.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
index ed874cad74e4..8229affb1ad9 100644
--- a/nixos/modules/programs/firefox.nix
+++ b/nixos/modules/programs/firefox.nix
@@ -313,7 +313,9 @@ in
             old.extraPrefsFiles or [ ]
             ++ cfg.autoConfigFiles
             ++ [ (pkgs.writeText "firefox-autoconfig.js" cfg.autoConfig) ];
-          nativeMessagingHosts = old.nativeMessagingHosts or [ ] ++ cfg.nativeMessagingHosts.packages;
+          nativeMessagingHosts = lib.unique (
+            old.nativeMessagingHosts or [ ] ++ cfg.nativeMessagingHosts.packages
+          );
           cfg = (old.cfg or { }) // cfg.wrapperConfig;
         }))
       ];
