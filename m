From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] etcd_3_5: fix env.CGO_ENABLED
Date: Wed, 27 Nov 2024 18:26:35 +0000
Message-ID: <359641.patch.7a2eff46a55c@nixpkgs.nixlore.dev>
In-Reply-To: <359641@nixpkgs.nixlore.dev>
References: <359641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359641/commits/7a2eff46a55c6c502656f1ed41d2e4dd954e37a7
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/etcd/3.5/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/etcd/3.5/default.nix b/pkgs/servers/etcd/3.5/default.nix
index 8b1ce476014d..c1da23912eab 100644
--- a/pkgs/servers/etcd/3.5/default.nix
+++ b/pkgs/servers/etcd/3.5/default.nix
@@ -21,7 +21,9 @@ let
     hash = etcdSrcHash;
   };
 
-  env.CGO_ENABLED = 0;
+  env = {
+    CGO_ENABLED = 0;
+  };
 
   meta = with lib; {
     description = "Distributed reliable key-value store for the most critical data of a distributed system";
@@ -35,7 +37,7 @@ let
     pname = "etcdserver";
 
     inherit
-      CGO_ENABLED
+      env
       meta
       src
       version
@@ -60,7 +62,7 @@ let
     pname = "etcdutl";
 
     inherit
-      CGO_ENABLED
+      env
       meta
       src
       version
@@ -75,7 +77,7 @@ let
     pname = "etcdctl";
 
     inherit
-      CGO_ENABLED
+      env
       meta
       src
       version
