From: "B4rc1" <0b4rc1@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] herbstluftwm: fix module
Date: Thu, 30 Nov 2023 14:27:27 +0000
Message-ID: <271198.patch.838c2235558e@nixpkgs.nixlore.dev>
In-Reply-To: <271198@nixpkgs.nixlore.dev>
References: <271198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271198/commits/838c2235558e0ffb2c36fdc9bce745c36cd3160d
X-GitHub-Login: B4rc1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/window-managers/herbstluftwm.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/window-managers/herbstluftwm.nix b/nixos/modules/services/x11/window-managers/herbstluftwm.nix
index 16ebc2bfe1d3..21e5357cce57 100644
--- a/nixos/modules/services/x11/window-managers/herbstluftwm.nix
+++ b/nixos/modules/services/x11/window-managers/herbstluftwm.nix
@@ -33,7 +33,10 @@ in
             (cfg.configFile != null)
             ''-c "${cfg.configFile}"''
             ;
-        in "${cfg.package}/bin/herbstluftwm ${configFileClause} &";
+        in ''
+          ${cfg.package}/bin/herbstluftwm ${configFileClause} &
+          waitPID=$!
+          '';
     };
     environment.systemPackages = [ cfg.package ];
   };
