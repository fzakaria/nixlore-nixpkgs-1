From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/homepage-dashboard: restore strict shell checks
Date: Sun, 23 Mar 2025 13:19:44 +0000
Message-ID: <392373.patch.7f27abf4a250@nixpkgs.nixlore.dev>
In-Reply-To: <392373@nixpkgs.nixlore.dev>
References: <392373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392373/commits/7f27abf4a25013161520992bc3e1281e9e3f8b94
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/homepage-dashboard.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/homepage-dashboard.nix b/nixos/modules/services/misc/homepage-dashboard.nix
index 7d8bf8ddfd37..72861fdbbe87 100644
--- a/nixos/modules/services/misc/homepage-dashboard.nix
+++ b/nixos/modules/services/misc/homepage-dashboard.nix
@@ -227,12 +227,14 @@ in
         Restart = "on-failure";
       };
 
+      enableStrictShellChecks = true;
+
       # Related:
       # * https://github.com/NixOS/nixpkgs/issues/346016 ("homepage-dashboard: cache dir is not cleared upon version upgrade")
       # * https://github.com/gethomepage/homepage/discussions/4560 ("homepage NixOS package does not clear cache on upgrade leaving broken state")
       # * https://github.com/vercel/next.js/discussions/58864 ("Feature Request: Allow configuration of cache dir")
       preStart = ''
-        rm -rf "$NIXPKGS_HOMEPAGE_CACHE_DIR"/*
+        rm -rf "''${NIXPKGS_HOMEPAGE_CACHE_DIR:?}"/*
       '';
     };
 
