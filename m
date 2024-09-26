From: "Erik Arvstedt" <erik.arvstedt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lnd: add default release tags to tags
Date: Thu, 26 Sep 2024 09:46:37 +0000
Message-ID: <344612.patch.a86a3f14c2e7@nixpkgs.nixlore.dev>
In-Reply-To: <344612@nixpkgs.nixlore.dev>
References: <344612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344612/commits/a86a3f14c2e79e6ecab2878179806e78e7de1aa9
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These tags are included in default lnd release builds.
---
 pkgs/applications/blockchains/lnd/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/blockchains/lnd/default.nix b/pkgs/applications/blockchains/lnd/default.nix
index 349fd19f3e6c..e015a5ceea1b 100644
--- a/pkgs/applications/blockchains/lnd/default.nix
+++ b/pkgs/applications/blockchains/lnd/default.nix
@@ -2,16 +2,21 @@
 , fetchFromGitHub
 , lib
 , tags ? [
+    # `RELEASE_TAGS` from https://github.com/lightningnetwork/lnd/blob/master/make/release_flags.mk
     "autopilotrpc"
     "chainrpc"
     "invoicesrpc"
     "kvdb_etcd"
     "kvdb_postgres"
+    "kvdb_sqlite"
     "monitoring"
-    "routerrpc"
+    "neutrinorpc"
+    "peersrpc"
     "signrpc"
     "walletrpc"
     "watchtowerrpc"
+    # Extra tags useful for testing
+    "routerrpc"
   ]
 }:
 
