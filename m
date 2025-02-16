From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3{9,10}.doc: fix build
Date: Sun, 16 Feb 2025 22:14:38 +0000
Message-ID: <382675.patch.4c468efa4022@nixpkgs.nixlore.dev>
In-Reply-To: <382675@nixpkgs.nixlore.dev>
References: <382675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382675/commits/4c468efa4022277ba19e3d15ab627b586df4092e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/cpython/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index d0cb05268d43..473d96d3ce6b 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -629,6 +629,11 @@ in with passthru; stdenv.mkDerivation (finalAttrs: {
         })
       ];
 
+      postPatch = lib.optionalString (pythonAtLeast "3.9" && pythonOlder "3.11") ''
+        substituteInPlace Doc/tools/extensions/pyspecific.py \
+          --replace-fail "from sphinx.util import status_iterator" "from sphinx.util.display import status_iterator"
+      '';
+
       dontConfigure = true;
 
       dontBuild = true;
