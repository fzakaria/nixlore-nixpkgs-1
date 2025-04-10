From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/tests: Fix eval for Nix >= 2.28
Date: Thu, 10 Apr 2025 16:34:38 +0000
Message-ID: <397730.patch.ea7c8fbcd6fd@nixpkgs.nixlore.dev>
In-Reply-To: <397730@nixpkgs.nixlore.dev>
References: <397730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397730/commits/ea7c8fbcd6fd1874076050e971952730cb51d876
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The componentised build is already in 2.28
---
 lib/tests/nix-for-tests.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/tests/nix-for-tests.nix b/lib/tests/nix-for-tests.nix
index a9a5b2f8de54..f5115aacc74b 100644
--- a/lib/tests/nix-for-tests.nix
+++ b/lib/tests/nix-for-tests.nix
@@ -14,7 +14,7 @@
 
 builtins.mapAttrs (
   attr: pkg:
-  if lib.versionAtLeast pkg.version "2.29pre" then
+  if lib.versionAtLeast pkg.version "2.28" then
     pkg.overrideScope (finalScope: prevScope: { aws-sdk-cpp = null; })
   else
     pkg.override { withAWS = false; }
