From: "nartsisss" <nartsiss+git@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] openobserve: refactor meta, add changelog
Date: Wed, 08 Jan 2025 19:18:16 +0000
Message-ID: <372209.patch.dfecf345a30e@nixpkgs.nixlore.dev>
In-Reply-To: <372209@nixpkgs.nixlore.dev>
References: <372209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372209/commits/dfecf345a30e1ad6eb33e866d5cce7859daeb8ac
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/openobserve/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/monitoring/openobserve/default.nix b/pkgs/servers/monitoring/openobserve/default.nix
index f4498c7056e4..487fc50c6428 100644
--- a/pkgs/servers/monitoring/openobserve/default.nix
+++ b/pkgs/servers/monitoring/openobserve/default.nix
@@ -97,11 +97,13 @@ rustPlatform.buildRustPackage {
     "--skip=tests::e2e_test"
   ];
 
-  meta = with lib; {
+
+  meta = {
     description = "Cloud-native observability platform built specifically for logs, metrics, traces, analytics & realtime user-monitoring";
     homepage = "https://github.com/openobserve/openobserve";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ happysalada ];
+    changelog = "https://github.com/openobserve/openobserve/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ happysalada ];
     mainProgram = "openobserve";
   };
 }
