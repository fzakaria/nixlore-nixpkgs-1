From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/misc: support old and new path-info output structure
Date: Thu, 30 May 2024 11:03:51 +0000
Message-ID: <315857.patch.903f315fe520@nixpkgs.nixlore.dev>
In-Reply-To: <315857@nixpkgs.nixlore.dev>
References: <315857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315857/commits/903f315fe520023066de2bcf992404fd5e244ec3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/misc.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/misc.nix b/nixos/tests/misc.nix
index 83e0f46be3ec..451bd8d4e319 100644
--- a/nixos/tests/misc.nix
+++ b/nixos/tests/misc.nix
@@ -73,16 +73,19 @@ let
 
 
         with subtest("nix-db"):
-            info = get_path_info("${foo}")
+            out = "${foo}"
+            info = get_path_info(out)
             print(info)
 
+            pathinfo = info[0] if isinstance(info, list) else info[out]
+
             if (
-                info[0]["narHash"]
+                pathinfo["narHash"]
                 != "sha256-BdMdnb/0eWy3EddjE83rdgzWWpQjfWPAj3zDIFMD3Ck="
             ):
                 raise Exception("narHash not set")
 
-            if info[0]["narSize"] != 128:
+            if pathinfo["narSize"] != 128:
                 raise Exception("narSize not set")
 
         with subtest("nixos-version"):
