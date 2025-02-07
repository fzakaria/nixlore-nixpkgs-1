From: "Yannick Markus" <ym@ymarkus.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/bookstack: add themes dir in dataDir
Date: Fri, 07 Feb 2025 10:34:50 +0000
Message-ID: <380048.patch.98c8ff6b8647@nixpkgs.nixlore.dev>
In-Reply-To: <380048@nixpkgs.nixlore.dev>
References: <380048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380048/commits/98c8ff6b864790d11c3906ec5ec1e3dee737b293
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/bookstack.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/bookstack.nix b/nixos/modules/services/web-apps/bookstack.nix
index 696f486cd90a..b4cb97159ab5 100644
--- a/nixos/modules/services/web-apps/bookstack.nix
+++ b/nixos/modules/services/web-apps/bookstack.nix
@@ -431,6 +431,7 @@ in {
       "${cfg.dataDir}/storage/framework/views".d = defaultConfig;
       "${cfg.dataDir}/storage/logs".d = defaultConfig;
       "${cfg.dataDir}/storage/uploads".d = defaultConfig;
+      "${cfg.dataDir}/themes".d = defaultConfig // { mode = "0750"; };
     };
 
     users = {
