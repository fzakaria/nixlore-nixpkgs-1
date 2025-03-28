From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/25] grafana-agent: mark broken
Date: Fri, 28 Mar 2025 14:36:41 +0000
Message-ID: <394017.patch.14b235a1fb6b@nixpkgs.nixlore.dev>
In-Reply-To: <394017@nixpkgs.nixlore.dev>
References: <394017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394017/commits/14b235a1fb6b1207e3c80c0f21b9fd0025b23bb5
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/gr/grafana-agent/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gr/grafana-agent/package.nix b/pkgs/by-name/gr/grafana-agent/package.nix
index 7e918981662a..ee5b17b77cd3 100644
--- a/pkgs/by-name/gr/grafana-agent/package.nix
+++ b/pkgs/by-name/gr/grafana-agent/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  buildGo122Module,
+  buildGoModule,
   fetchFromGitHub,
   fetchYarnDeps,
   fixup-yarn-lock,
@@ -14,9 +14,7 @@
   yarn,
 }:
 
-# Breaks with Go 1.23: https://github.com/grafana/agent/issues/6972
-# FIXME: unpin when fixed upstream
-buildGo122Module rec {
+buildGoModule rec {
   pname = "grafana-agent";
   version = "0.44.2";
 
@@ -130,5 +128,9 @@ buildGo122Module rec {
       emilylange
     ];
     mainProgram = "grafana-agent";
+    # Breaks with Go 1.23: https://github.com/grafana/agent/issues/6972
+    # Binary panics at runtime with:
+    # 'panic: pattern "GET /debug/pprof/" (registered at net/http/pprof/pprof.go:100) conflicts with pattern "/debug/pprof/delta_heap"'
+    broken = true;
   };
 }
