From: "Robert Cambridge" <robert@cambridge.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] also restart dex if the environment file changes
Date: Sun, 22 Sep 2024 14:41:14 +0000
Message-ID: <343733.patch.6178d10cb1c8@nixpkgs.nixlore.dev>
In-Reply-To: <343733@nixpkgs.nixlore.dev>
References: <343733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343733/commits/6178d10cb1c85d9d0507ec488ee63bbfcff1f93b
X-GitHub-Login: rcambrj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/dex.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/web-apps/dex.nix b/nixos/modules/services/web-apps/dex.nix
index 7fbbd8a0c284..197609283aa5 100644
--- a/nixos/modules/services/web-apps/dex.nix
+++ b/nixos/modules/services/web-apps/dex.nix
@@ -124,6 +124,8 @@ in
       } // optionalAttrs (cfg.environmentFile != null) {
         EnvironmentFile = cfg.environmentFile;
       };
+    } // optionalAttrs (cfg.environmentFile != null) {
+      restartTriggers = [ cfg.environmentFile ];
     };
   };
 
