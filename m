From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ci/eval/compare: fix unbounded rebuild labels
Date: Sun, 22 Jun 2025 19:25:50 +0000
Message-ID: <419072.patch.3b0992e0d3bf@nixpkgs.nixlore.dev>
In-Reply-To: <419072@nixpkgs.nixlore.dev>
References: <419072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419072/commits/3b0992e0d3bf779d0e8b16dd83cd2c841196dd2c
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With enough rebuilds, this will currently lead to:

```
error: cannot compare null with an integer
```
---
 ci/eval/compare/utils.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/eval/compare/utils.nix b/ci/eval/compare/utils.nix
index d34299ca4654..5dcb97e97535 100644
--- a/ci/eval/compare/utils.nix
+++ b/ci/eval/compare/utils.nix
@@ -176,7 +176,7 @@ rec {
       lib.mapAttrsToList (
         kernel: rebuildCount:
         let
-          range = from: to: from <= rebuildCount && (rebuildCount <= to || to == null);
+          range = from: to: from <= rebuildCount && (to == null || rebuildCount <= to);
         in
         lib.mapAttrs' (number: lib.nameValuePair "10.rebuild-${kernel}: ${number}") {
           "0" = range 0 0;
