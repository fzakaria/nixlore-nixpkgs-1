From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] pkgs/top-level/release-attrpaths-superset.nix: exempt AAAAAASomeThingsFailToEvaluate from warnings
Date: Thu, 30 Nov 2023 04:13:55 +0000
Message-ID: <271101.patch.98d54942318f@nixpkgs.nixlore.dev>
In-Reply-To: <271101@nixpkgs.nixlore.dev>
References: <271101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271101/commits/98d54942318ff9f9c2f44dc1162b7096a5e54929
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
