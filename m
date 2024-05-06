From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] grafana-loki,promtail: 2.9.6 -> 2.9.7
Date: Mon, 06 May 2024 16:43:11 +0000
Message-ID: <309600.patch.b1a79b0dee58@nixpkgs.nixlore.dev>
In-Reply-To: <309600@nixpkgs.nixlore.dev>
References: <309600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309600/commits/b1a79b0dee581fb5d6e01a65628b03e45df2da53
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This release bumps the go version upstream uses in their CI.

Meaning from nixpkgs' perspective, this is more or less an empty no-op
release.

Which is why I initially did not intend to bump to this version.

But there is 2.9.8 now, containing a security related golang.org/x/net
bump, so...

https://github.com/grafana/loki/releases/tag/v2.9.7

diff: https://github.com/grafana/loki/compare/v2.9.6...v2.9.7
---
 pkgs/servers/monitoring/loki/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/loki/default.nix b/pkgs/servers/monitoring/loki/default.nix
index 7aabe209538e..7af00a0aa0b1 100644
--- a/pkgs/servers/monitoring/loki/default.nix
+++ b/pkgs/servers/monitoring/loki/default.nix
@@ -8,14 +8,14 @@
 }:
 
 buildGoModule rec {
-  version = "2.9.6";
+  version = "2.9.7";
   pname = "grafana-loki";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "loki";
     rev = "v${version}";
-    hash = "sha256-79hK7axHf6soku5DvdXkE/0K4WKc4pnS9VMbVc1FS2I=";
+    hash = "sha256-6FCO9FvhWhQzPYLSPU2Zv5Zgw+I0VE6AmAZb9WZohYI=";
   };
 
   vendorHash = null;
