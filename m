From: "stuebinm" <stuebinm@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mattermost: remove obsolete argument from callPackage
Date: Mon, 17 Jun 2024 01:41:55 +0000
Message-ID: <320408.patch.e2285d773cbd@nixpkgs.nixlore.dev>
In-Reply-To: <320408@nixpkgs.nixlore.dev>
References: <320408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320408/commits/e2285d773cbd8194103d17dd082d1cce4a6970fb
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the default version was raised to Go 1.22 in
94ed0781e9f270a2d4a040f8e827f724cc54946f, so it is no longer
necessary to set it explicitly.

(cherry picked from commit 21fd1a38193e18e2cfd3669179cf4ba827797f21)
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c3db907dec9b..b078c6fa6be6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25884,7 +25884,7 @@ with pkgs;
 
   matrix-alertmanager = callPackage ../servers/monitoring/matrix-alertmanager { };
 
-  mattermost = callPackage ../servers/mattermost { buildGoModule = buildGo122Module; };
+  mattermost = callPackage ../servers/mattermost { };
   matterircd = callPackage ../servers/mattermost/matterircd.nix { };
   matterbridge = callPackage ../servers/matterbridge { };
 
