From: "Sandeep Patel" <96694484+sandptel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/fprintd: add elanmoc2 support
Date: Mon, 09 Dec 2024 15:21:37 +0000
Message-ID: <363609.patch.ca687fc86704@nixpkgs.nixlore.dev>
In-Reply-To: <363609@nixpkgs.nixlore.dev>
References: <363609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363609/commits/ca687fc86704520ebbea04c3e34e4c09d6b20962
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/fprintd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/fprintd.nix b/nixos/modules/services/security/fprintd.nix
index 1995c686db85..9fcaf1d21f45 100644
--- a/nixos/modules/services/security/fprintd.nix
+++ b/nixos/modules/services/security/fprintd.nix
@@ -77,7 +77,7 @@ in
     };
 
     # Apply overlay if elanmoc2 is enabled
-    nixpkgs.overlays = mkIf cfg.elanmoc2.enable [ myOverlay ];
+    nixpkgs.overlays = lib.mkIf cfg.elanmoc2.enable [ myOverlay ];
 
   };
 }
