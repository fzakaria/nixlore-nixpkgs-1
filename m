From: "transcaffeine" <transcaffeine@finally.coffee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/gotosocial: adjust for gotosocial 0.18.1+
Date: Wed, 26 Feb 2025 08:19:46 +0000
Message-ID: <385196.patch.279d4dc258b0@nixpkgs.nixlore.dev>
In-Reply-To: <385196@nixpkgs.nixlore.dev>
References: <385196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385196/commits/279d4dc258b001e7903fd15f5ef1ac5c56765b6d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6f3912bfd3391fb342dbcdd1d8b3eacdc2aec5e6)
---
 nixos/tests/web-apps/gotosocial.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/web-apps/gotosocial.nix b/nixos/tests/web-apps/gotosocial.nix
index 7edb04ac9df9..ecbf62fe8b6b 100644
--- a/nixos/tests/web-apps/gotosocial.nix
+++ b/nixos/tests/web-apps/gotosocial.nix
@@ -13,6 +13,7 @@
         settings = {
           host = "localhost:8081";
           port = 8081;
+          instance-stats-mode = "serve";
         };
       };
     };
@@ -21,9 +22,11 @@
     machine.wait_for_unit("gotosocial.service")
     machine.wait_for_unit("postgresql.service")
     machine.wait_for_open_port(8081)
+    # Database migrations are running, wait until gotosocial no longer serves 503
+    machine.wait_until_succeeds("curl -sS -f http://localhost:8081/readyz", timeout=300)
 
     # check user registration via cli
     machine.succeed("gotosocial-admin account create --username nickname --email email@example.com --password kurtz575VPeBgjVm")
-    machine.succeed("curl -sS -f http://localhost:8081/nodeinfo/2.0 | jq '.usage.users.total' | grep -q '^1$'")
+    machine.wait_until_succeeds("curl -sS -f http://localhost:8081/nodeinfo/2.0 | jq '.usage.users.total' | grep -q '^1$'")
   '';
 }
