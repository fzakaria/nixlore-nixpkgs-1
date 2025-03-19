From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] nixos/homepage-dashboard: minor refactor for readability
Date: Wed, 19 Mar 2025 09:44:45 +0000
Message-ID: <391235.patch.737bf8c806de@nixpkgs.nixlore.dev>
In-Reply-To: <391235@nixpkgs.nixlore.dev>
References: <391235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391235/commits/737bf8c806de5dc8cffa8e5216d7964d9d87d9b4
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/homepage-dashboard.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/misc/homepage-dashboard.nix b/nixos/modules/services/misc/homepage-dashboard.nix
index 193f70784087..7d8bf8ddfd37 100644
--- a/nixos/modules/services/misc/homepage-dashboard.nix
+++ b/nixos/modules/services/misc/homepage-dashboard.nix
@@ -227,11 +227,11 @@ in
         Restart = "on-failure";
       };
 
+      # Related:
+      # * https://github.com/NixOS/nixpkgs/issues/346016 ("homepage-dashboard: cache dir is not cleared upon version upgrade")
+      # * https://github.com/gethomepage/homepage/discussions/4560 ("homepage NixOS package does not clear cache on upgrade leaving broken state")
+      # * https://github.com/vercel/next.js/discussions/58864 ("Feature Request: Allow configuration of cache dir")
       preStart = ''
-        # Related:
-        # * https://github.com/NixOS/nixpkgs/issues/346016 ("homepage-dashboard: cache dir is not cleared upon version upgrade")
-        # * https://github.com/gethomepage/homepage/discussions/4560 ("homepage NixOS package does not clear cache on upgrade leaving broken state")
-        # * https://github.com/vercel/next.js/discussions/58864 ("Feature Request: Allow configuration of cache dir")
         rm -rf "$NIXPKGS_HOMEPAGE_CACHE_DIR"/*
       '';
     };
