From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/26] pkgs/top-level/release-attrpaths-superset.nix: exempt AAAAAASomeThingsFailToEvaluate from warnings
Date: Thu, 23 Nov 2023 09:36:04 +0000
Message-ID: <269403.patch.c6b12e290e30@nixpkgs.nixlore.dev>
In-Reply-To: <269403@nixpkgs.nixlore.dev>
References: <269403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269403/commits/c6b12e290e30bb6850046968b3652827277df11c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-attrpaths-superset.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/release-attrpaths-superset.nix b/pkgs/top-level/release-attrpaths-superset.nix
index a3b58be0287e..de122a50353f 100644
--- a/pkgs/top-level/release-attrpaths-superset.nix
+++ b/pkgs/top-level/release-attrpaths-superset.nix
@@ -145,7 +145,7 @@ let
       result =
         if tried.success
         then tried.value
-        else if enableWarnings
+        else if enableWarnings && path != [ "AAAAAASomeThingsFailToEvaluate" ]
         then lib.warn "tryEval failed at: ${lib.concatStringsSep "." path}" []
         else [];
     in
