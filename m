From: "Jonathan Davies" <jd@upthedownstair.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/thanos: Changed query.replica-labels to a list parameter.
Date: Thu, 28 Dec 2023 19:49:01 +0000
Message-ID: <277395.patch.e2001f1d51ef@nixpkgs.nixlore.dev>
In-Reply-To: <277395@nixpkgs.nixlore.dev>
References: <277395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277395/commits/e2001f1d51ef8bab05d4b57bfc93ed58468abfcf
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: #273432
(cherry picked from commit c57a4037f5d2a27de8ef9fde4006df7828a21d90)
---
 nixos/modules/services/monitoring/thanos.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/monitoring/thanos.nix b/nixos/modules/services/monitoring/thanos.nix
index db8641aa6146..67c0ed0621a8 100644
--- a/nixos/modules/services/monitoring/thanos.nix
+++ b/nixos/modules/services/monitoring/thanos.nix
@@ -394,9 +394,8 @@ let
         Maximum number of queries processed concurrently by query node.
       '';
 
-      query.replica-labels = mkAttrsParam "query.replica-label" ''
+      query.replica-labels = mkListParam "query.replica-label" ''
         Labels to treat as a replica indicator along which data is
-
         deduplicated.
 
         Still you will be able to query without deduplication using
