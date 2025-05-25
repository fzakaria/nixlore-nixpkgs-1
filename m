From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texlivePackages: generate fixed-hashes.nix without nixfmt
Date: Sun, 25 May 2025 20:39:21 +0000
Message-ID: <410920.patch.16bd22c08968@nixpkgs.nixlore.dev>
In-Reply-To: <410920@nixpkgs.nixlore.dev>
References: <410920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410920/commits/16bd22c08968cd7af427020c1267acc0dc84c028
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tex/texlive/generate-fixed-hashes.nix     | 19 ++++++-------------
 1 file changed, 6 insertions(+), 13 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/generate-fixed-hashes.nix b/pkgs/tools/typesetting/tex/texlive/generate-fixed-hashes.nix
index 440f303ec4c0..23b743757d75 100644
--- a/pkgs/tools/typesetting/tex/texlive/generate-fixed-hashes.nix
+++ b/pkgs/tools/typesetting/tex/texlive/generate-fixed-hashes.nix
@@ -40,7 +40,7 @@ let
 
   hash = fod: fod.outputHash or (builtins.readFile (computeHash fod));
 
-  hashes = fods: concatMapStrings ({ tlType, ... }@p: ''${tlType}="${hash p}";'') fods;
+  hashes = fods: concatMapStrings ({ tlType, ... }@p: "    ${tlType} = \"${hash p}\";\n") fods;
 
   hashLine =
     {
@@ -54,22 +54,15 @@ let
       # NOTE: the fixed naming scheme must match default.nix
       fixedName = "${pname}-${toString revision}${extraRevision}";
     in
-    optionalString (fods != [ ]) ''
-      ${strings.escapeNixIdentifier fixedName}={${hashes fods}};
-    '';
+    optionalString (fods != [ ]) "  ${strings.escapeNixIdentifier fixedName} = {\n${hashes fods}  };\n";
 in
 {
   # fixedHashesNix uses 'import from derivation' which does not parallelize well
   # you should build newHashes first, before evaluating (and building) fixedHashesNix
   newHashes = map computeHash (filter (fod: !fod ? outputHash) fods);
 
-  fixedHashesNix =
-    runCommand "fixed-hashes.nix"
-      {
-        unformatted = writeText "fixed-hashes.nix" "{${concatMapStrings hashLine sorted}}";
-        nativeBuildInputs = [ pkgs.nixfmt ];
-      }
-      ''
-        cat "$unformatted" | nixfmt > "$out"
-      '';
+  fixedHashesNix = writeText "fixed-hashes.nix" ''
+    {
+    ${concatMapStrings hashLine sorted}}
+  '';
 }
