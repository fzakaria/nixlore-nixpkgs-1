From: "Valentin Gagarin" <valentin.gagarin@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/misc: don't test experimental `nix path-info`
Date: Tue, 04 Jun 2024 07:06:27 +0000
Message-ID: <317125.patch.0e980da28a24@nixpkgs.nixlore.dev>
In-Reply-To: <317125@nixpkgs.nixlore.dev>
References: <317125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317125/commits/0e980da28a2498cffeed36c763a4331174505e49
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is both an infinite source of maintenance effort on the
distribution side and a surefire way to paint Nix development into a corner
---
 nixos/tests/misc.nix | 22 ----------------------
 1 file changed, 22 deletions(-)

diff --git a/nixos/tests/misc.nix b/nixos/tests/misc.nix
index 451bd8d4e319..3956a7b5d2e7 100644
--- a/nixos/tests/misc.nix
+++ b/nixos/tests/misc.nix
@@ -66,28 +66,6 @@ let
         import json
 
 
-        def get_path_info(path):
-            result = machine.succeed(f"nix --option experimental-features nix-command path-info --json {path}")
-            parsed = json.loads(result)
-            return parsed
-
-
-        with subtest("nix-db"):
-            out = "${foo}"
-            info = get_path_info(out)
-            print(info)
-
-            pathinfo = info[0] if isinstance(info, list) else info[out]
-
-            if (
-                pathinfo["narHash"]
-                != "sha256-BdMdnb/0eWy3EddjE83rdgzWWpQjfWPAj3zDIFMD3Ck="
-            ):
-                raise Exception("narHash not set")
-
-            if pathinfo["narSize"] != 128:
-                raise Exception("narSize not set")
-
         with subtest("nixos-version"):
             machine.succeed("[ `nixos-version | wc -w` = 2 ]")
 
