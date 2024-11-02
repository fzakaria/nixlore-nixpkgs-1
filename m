From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lim/formats: support multi-doc YAML output
Date: Sat, 02 Nov 2024 10:32:08 +0000
Message-ID: <353081.patch.2179f3875378@nixpkgs.nixlore.dev>
In-Reply-To: <353081@nixpkgs.nixlore.dev>
References: <353081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353081/commits/2179f38753788b368679f4142db3812f93624566
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When passing `{ multidoc = true; }` to `lib.formats.yaml`, the topmost
object is expected to be a list and it will be rendered as a multi-doc
YAML instead of an array.

The default behaviour does not change.
---
 pkgs/pkgs-lib/formats.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 03663ad96b97..2cf63c0c7073 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -76,16 +76,21 @@ rec {
 
   };
 
-  yaml = {}: {
+  yaml = {multidoc ? false}: {
 
-    generate = name: value: pkgs.callPackage ({ runCommand, remarshal }: runCommand name {
-      nativeBuildInputs = [ remarshal ];
+    generate = name: value: pkgs.callPackage ({ runCommand, remarshal, jq }: runCommand name {
+      nativeBuildInputs = [ remarshal ] ++ lib.optionals multidoc [ jq ];
       value = builtins.toJSON value;
       passAsFile = [ "value" ];
       preferLocalBuild = true;
-    } ''
+    } (if multidoc then ''
+      jq -c '.[]' < "$valuePath" | while IFS= read -r line; do
+        echo "---"
+        echo "$line" | json2yaml
+      done > "$out"
+    '' else ''
       json2yaml "$valuePath" "$out"
-    '') {};
+    '')) {};
 
     type = let
       valueType = nullOr (oneOf [
