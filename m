From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] texlivePackages: more defensive creation of output symlinks
Date: Sun, 23 Jun 2024 09:45:18 +0000
Message-ID: <321932.patch.21ff12b618be@nixpkgs.nixlore.dev>
In-Reply-To: <321932@nixpkgs.nixlore.dev>
References: <321932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321932/commits/21ff12b618beb2d43a9f2440f6d589c7f001284b
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tex/texlive/build-texlive-package.nix          | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
index ac4375c1960d..5b4a2157af40 100644
--- a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
+++ b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
@@ -235,15 +235,15 @@ let
       '';
     }
     # each output is just a symlink to the corresponding container
-    # if the container is missing (that is, outputs == [ ]), create a file, to prevent passing the package to .withPackages
+    # if there are no containers (that is, outputs == [ ]), create a file, to forbid passing the package to .withPackages
     ''
-      for outputName in ''${!outputs[@]} ; do
-        if [[ -n ''${outputDrvs[$outputName]} ]] ; then
+      if [[ ''${#outputDrvs[@]} -gt 0 ]] ; then
+        for outputName in ''${!outputs[@]} ; do
           ln -s "''${outputDrvs[$outputName]}" "''${outputs[$outputName]}"
-        else
-          touch "''${outputs[$outputName]}"
-        fi
-      done
+        done
+      else
+        touch "$out"
+      fi
     '';
 in
 if outputs == [ ] then removeAttrs fakeTeX [ "outputSpecified" ] else build // outputDrvs
