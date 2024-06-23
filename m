From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] texlive.pkgs: export containers instead of the `build` derivations
Date: Sun, 23 Jun 2024 09:45:19 +0000
Message-ID: <321932.patch.3345e0222088@nixpkgs.nixlore.dev>
In-Reply-To: <321932@nixpkgs.nixlore.dev>
References: <321932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321932/commits/3345e02220886d8bc3404a8baa3a092173cf876c
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../typesetting/tex/texlive/build-texlive-package.nix    | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
index 5b4a2157af40..bff3ffe84cd4 100644
--- a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
+++ b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
@@ -91,6 +91,11 @@ let
     lib.optional hasInfo "info";
   outputDrvs = lib.getAttrs outputs containers;
 
+  # derivation for texlive.pkgs
+  mainDrv = removeAttrs (if outputs == [ ] then fakeTeX else containers.${builtins.head outputs}) [ "outputSpecified" ]
+    # pretend to have all outputs (for use in build-tex-env.nix)
+    // { inherit outputs; };
+
   passthru = {
     # metadata
     inherit pname;
@@ -98,6 +103,8 @@ let
     version = version + extraVersion;
     # containers behave like specified outputs
     outputSpecified = true;
+    # derivation for top level texlivePackages
+    inherit build;
   } // lib.optionalAttrs (args ? deps) { tlDeps = args.deps; }
   // lib.optionalAttrs (args ? fontMaps) { inherit (args) fontMaps; }
   // lib.optionalAttrs (args ? formats) { inherit (args) formats; }
@@ -246,4 +253,4 @@ let
       fi
     '';
 in
-if outputs == [ ] then removeAttrs fakeTeX [ "outputSpecified" ] else build // outputDrvs
+mainDrv
