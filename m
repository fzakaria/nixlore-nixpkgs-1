From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lib.escapeNixIdentifier: Save intermediate regex match string
Date: Sun, 03 Mar 2024 07:33:03 +0000
Message-ID: <292964.patch.fc8d5b481798@nixpkgs.nixlore.dev>
In-Reply-To: <292964@nixpkgs.nixlore.dev>
References: <292964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292964/commits/fc8d5b481798346f7ef75b0c35d9da3212b9bf12
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index 47ee095f1b68..65ff5237f3bf 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -541,9 +541,13 @@ rec {
        escapeNixIdentifier "0abc"
        => "\"0abc\""
   */
-  escapeNixIdentifier = s:
+  escapeNixIdentifier =
+    let
+      matchIdentifier = match "[a-zA-Z_][a-zA-Z0-9_'-]*";
+    in
+    s:
     # Regex from https://github.com/NixOS/nix/blob/d048577909e383439c2549e849c5c2f2016c997e/src/libexpr/lexer.l#L91
-    if match "[a-zA-Z_][a-zA-Z0-9_'-]*" s != null
+    if matchIdentifier s != null
     then s else escapeNixString s;
 
   /* Escapes a string such that it is safe to include verbatim in an XML
