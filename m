From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: fix string indentation for preUnpack of melpaBuild
Date: Thu, 06 Feb 2025 16:14:20 +0000
Message-ID: <379860.patch.5a3fb9747803@nixpkgs.nixlore.dev>
In-Reply-To: <379860@nixpkgs.nixlore.dev>
References: <379860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379860/commits/5a3fb974780323d4c3fcce7a60841fc4994611d0
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/build-support/melpa.nix     | 32 +++++++++----------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/applications/editors/emacs/build-support/melpa.nix b/pkgs/applications/editors/emacs/build-support/melpa.nix
index 1258f8b7c26d..bdca913e865d 100644
--- a/pkgs/applications/editors/emacs/build-support/melpa.nix
+++ b/pkgs/applications/editors/emacs/build-support/melpa.nix
@@ -119,28 +119,28 @@ lib.extendMkDerivation {
 
       preUnpack =
         ''
-              mkdir -p "$NIX_BUILD_TOP/recipes"
-              recipeFile="$NIX_BUILD_TOP/recipes/$ename"
-              if [ -r "$recipe" ]; then
-                ln -s "$recipe" "$recipeFile"
-                nixInfoLog "link recipe"
-              elif [ -n "$recipe" ]; then
-                printf "%s" "$recipe" > "$recipeFile"
-                nixInfoLog "write recipe"
-              else
-                cat > "$recipeFile" <<'EOF'
+          mkdir -p "$NIX_BUILD_TOP/recipes"
+          recipeFile="$NIX_BUILD_TOP/recipes/$ename"
+          if [ -r "$recipe" ]; then
+            ln -s "$recipe" "$recipeFile"
+            nixInfoLog "link recipe"
+          elif [ -n "$recipe" ]; then
+            printf "%s" "$recipe" > "$recipeFile"
+            nixInfoLog "write recipe"
+          else
+            cat > "$recipeFile" <<'EOF'
           (${finalAttrs.ename} :fetcher git :url "" ${
             lib.optionalString (finalAttrs.files != null) ":files ${finalAttrs.files}"
           })
           EOF
-                nixInfoLog "use default recipe"
-              fi
-              nixInfoLog "recipe content:" "$(< $recipeFile)"
-              unset -v recipeFile
+            nixInfoLog "use default recipe"
+          fi
+          nixInfoLog "recipe content:" "$(< $recipeFile)"
+          unset -v recipeFile
 
-              ln -s "$packageBuild" "$NIX_BUILD_TOP/package-build"
+          ln -s "$packageBuild" "$NIX_BUILD_TOP/package-build"
 
-              mkdir -p "$NIX_BUILD_TOP/packages"
+          mkdir -p "$NIX_BUILD_TOP/packages"
         ''
         + preUnpack;
 
