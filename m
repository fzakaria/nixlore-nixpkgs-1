From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] grafana-alloy: fix updateScript selecting the wrong tag
Date: Tue, 04 Mar 2025 11:54:07 +0000
Message-ID: <386991.patch.333122915b41@nixpkgs.nixlore.dev>
In-Reply-To: <386991@nixpkgs.nixlore.dev>
References: <386991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386991/commits/333122915b411280b1dda3eb655946ba596ccbf9
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/grafana/alloy has tags not just for the binary
releases of grafana-alloy itself, but also for their helm-chart and
their oci build-image.

By adding --version-regex to nix-update, we filter out those unwanted
tags that would otherwise make the update script fail.
---
 pkgs/by-name/gr/grafana-alloy/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/grafana-alloy/package.nix b/pkgs/by-name/gr/grafana-alloy/package.nix
index 37334cc5c58d..e4ace211d204 100644
--- a/pkgs/by-name/gr/grafana-alloy/package.nix
+++ b/pkgs/by-name/gr/grafana-alloy/package.nix
@@ -127,7 +127,12 @@ buildGoModule rec {
         package = grafana-alloy;
       };
     };
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "v(.+)"
+      ];
+    };
     # alias for nix-update to be able to find and update this attribute
     offlineCache = yarnOfflineCache;
   };
