From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grafana: download more ram
Date: Sun, 28 Jan 2024 12:37:17 +0000
Message-ID: <284505.patch.4ed50a508c2a@nixpkgs.nixlore.dev>
In-Reply-To: <284505@nixpkgs.nixlore.dev>
References: <284505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284505/commits/4ed50a508c2aa09c5e9f0ee707a39ddfe1c4c618
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/grafana/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
index 53ca53651243..fcb3c1f2ed3b 100644
--- a/pkgs/servers/monitoring/grafana/default.nix
+++ b/pkgs/servers/monitoring/grafana/default.nix
@@ -132,6 +132,9 @@ buildGoModule rec {
     yarn config set enableTelemetry 0
     yarn config set cacheFolder $offlineCache
     yarn --immutable-cache
+
+    # The build OOMs on memory constrained aarch64 without this
+    export NODE_OPTIONS=--max_old_space_size=4096
   '';
 
   postBuild = ''
