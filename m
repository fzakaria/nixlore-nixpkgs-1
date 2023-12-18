From: "Reed" <mrnitsuj1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium: never use libpng-apng patch
Date: Mon, 18 Dec 2023 17:33:45 +0000
Message-ID: <275231.patch.9ed481158253@nixpkgs.nixlore.dev>
In-Reply-To: <275231@nixpkgs.nixlore.dev>
References: <275231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275231/commits/9ed4811582532c2b3d3633fff422bd6061ed42f0
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fcdea38355b817b86101b9bb6f717858bc96b4eb)
---
 pkgs/applications/networking/browsers/chromium/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 50d11ff39d84..c55b14a5e775 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -195,7 +195,7 @@ let
       buildPlatformLlvmStdenv.cc
       pkg-config
       libuuid
-      libpng # needed for "host/generate_colors_info"
+      (libpng.override { apngSupport = false; }) # needed for "host/generate_colors_info"
     ]
     # When cross-compiling, chromium builds a huge proportion of its
     # components for both the `buildPlatform` (which it calls
