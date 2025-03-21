From: "Scott Edlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/homepage-dashboard: fix shellcheck SC2115
Date: Fri, 21 Mar 2025 17:01:08 +0000
Message-ID: <391902.patch.31ad29e157aa@nixpkgs.nixlore.dev>
In-Reply-To: <391902@nixpkgs.nixlore.dev>
References: <391902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391902/commits/31ad29e157aa074ece4c49d93cc0f5c5eeb3c6d1
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error if variable is null or unset.
---
 nixos/modules/services/misc/homepage-dashboard.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/homepage-dashboard.nix b/nixos/modules/services/misc/homepage-dashboard.nix
index db21a57989ad..3a3bc8f6d60e 100644
--- a/nixos/modules/services/misc/homepage-dashboard.nix
+++ b/nixos/modules/services/misc/homepage-dashboard.nix
@@ -255,12 +255,14 @@ in
           Restart = "on-failure";
         };
 
+        enableStrictShellChecks = true;
+
         preStart = ''
           # Related:
           # * https://github.com/NixOS/nixpkgs/issues/346016 ("homepage-dashboard: cache dir is not cleared upon version upgrade")
           # * https://github.com/gethomepage/homepage/discussions/4560 ("homepage NixOS package does not clear cache on upgrade leaving broken state")
           # * https://github.com/vercel/next.js/discussions/58864 ("Feature Request: Allow configuration of cache dir")
-          rm -rf "$NIXPKGS_HOMEPAGE_CACHE_DIR"/*
+          rm -rf "''${NIXPKGS_HOMEPAGE_CACHE_DIR:?}"/*
         '';
       };
 
