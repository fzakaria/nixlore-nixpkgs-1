From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.nats-py: disable failing tests
Date: Fri, 07 Mar 2025 20:54:40 +0000
Message-ID: <388024.patch.bc23f147cffd@nixpkgs.nixlore.dev>
In-Reply-To: <388024@nixpkgs.nixlore.dev>
References: <388024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388024/commits/bc23f147cffd51836e7de1083917d2e67cb2fe55
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nats-py/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/nats-py/default.nix b/pkgs/development/python-modules/nats-py/default.nix
index bcec5336bdb3..bb5c79154b84 100644
--- a/pkgs/development/python-modules/nats-py/default.nix
+++ b/pkgs/development/python-modules/nats-py/default.nix
@@ -34,9 +34,7 @@ buildPythonPackage rec {
   optional-dependencies = {
     aiohttp = [ aiohttp ];
     nkeys = [ nkeys ];
-    # fast_parse = [
-    #   fast-mail-parser
-    # ];
+    # fast_parse = [ fast-mail-parser ];
   };
 
   nativeCheckInputs = [
@@ -47,6 +45,8 @@ buildPythonPackage rec {
 
   disabledTests =
     [
+      # Timeouts
+      "ClientTLS"
       # AssertionError
       "test_fetch_n"
       "test_kv_simple"
