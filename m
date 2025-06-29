From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/17] stdenv: pURL github speed optimization
Date: Sun, 29 Jun 2025 21:54:38 +0000
Message-ID: <421125.patch.0a69474ed34e@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125/commits/0a69474ed34ef6a4e82804b4b2d844deb126a1ab
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgithub/default.nix | 50 +++++++++-------------
 1 file changed, 21 insertions(+), 29 deletions(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index fbbf1dd153b1..caf82cf7de53 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -43,35 +43,27 @@ lib.makeOverridable (
     );
     baseUrl = "https://${githubBase}/${owner}/${repo}";
     newMeta =
-      lib.recursiveUpdate
-        (
-          meta
-          // {
-            homepage = meta.homepage or baseUrl;
-          }
-          // lib.optionalAttrs (position != null) {
-            # to indicate where derivation originates, similar to make-derivation.nix's mkDerivation
-            position = "${position.file}:${toString position.line}";
-          }
-        )
-
-        (
-          {
-            identifiers.purlParts =
-              if githubBase == "github.com" then
-                {
-                  type = "github";
-                  # https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/types-doc/github-definition.md
-                  spec = "${owner}/${repo}@${(lib.revOrTag rev tag)}";
-                }
-              else
-                {
-                  type = "generic";
-                  # https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/types-doc/generic-definition.md
-                  spec = "${repo}?vcs_url=https://${githubBase}/${owner}/${repo}@${(lib.revOrTag rev tag)}";
-                };
-          }
-        );
+      meta
+      // {
+        homepage = meta.homepage or baseUrl;
+        identifiers.purlParts =
+          if githubBase == "github.com" then
+            {
+              type = "github";
+              # https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/types-doc/github-definition.md
+              spec = "${owner}/${repo}@${(lib.revOrTag rev tag)}";
+            }
+          else
+            {
+              type = "generic";
+              # https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/types-doc/generic-definition.md
+              spec = "${repo}?vcs_url=https://${githubBase}/${owner}/${repo}@${(lib.revOrTag rev tag)}";
+            };
+      }
+      // lib.optionalAttrs (position != null) {
+        # to indicate where derivation originates, similar to make-derivation.nix's mkDerivation
+        position = "${position.file}:${toString position.line}";
+      };
 
     passthruAttrs = removeAttrs args [
       "owner"
