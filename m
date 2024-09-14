From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] emacs.pkgs.elpaPackages.plz: move to common overrides
Date: Sat, 14 Sep 2024 20:12:21 +0000
Message-ID: <341912.patch.2f63405c2e11@nixpkgs.nixlore.dev>
In-Reply-To: <341912@nixpkgs.nixlore.dev>
References: <341912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341912/commits/2f63405c2e11a54fc99e80c3635c6014c2118e23
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/elpa-common-overrides.nix   | 18 ++++++++++++++++++
 .../emacs/elisp-packages/elpa-packages.nix     | 14 --------------
 2 files changed, 18 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-common-overrides.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-common-overrides.nix
index 2ecdf453abaf..a181f85ed61c 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/elpa-common-overrides.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/elpa-common-overrides.nix
@@ -97,6 +97,24 @@ in
     };
   });
 
+  plz = super.plz.overrideAttrs (old: {
+    dontUnpack = false;
+    postPatch =
+      old.postPatch or ""
+      + "\n"
+      + ''
+        substituteInPlace plz.el \
+          --replace-fail 'plz-curl-program "curl"' 'plz-curl-program "${lib.getExe pkgs.curl}"'
+      '';
+    preInstall =
+      old.preInstall or ""
+      + "\n"
+      + ''
+        tar -cf "$ename-$version.tar" --transform "s,^,$ename-$version/," * .[!.]*
+        src="$ename-$version.tar"
+      '';
+  });
+
   pq = super.pq.overrideAttrs (old: {
     buildInputs = old.buildInputs or [ ] ++ [ pkgs.postgresql ];
   });
diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix
index a122211031b9..283c762bd2ae 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix
@@ -57,20 +57,6 @@ self: let
         else super.org-transclusion;
       rcirc-menu = markBroken super.rcirc-menu; # Missing file header
 
-      plz = super.plz.overrideAttrs (
-        old: {
-          dontUnpack = false;
-          postPatch = old.postPatch or "" + ''
-            substituteInPlace ./plz.el \
-              --replace 'plz-curl-program "curl"' 'plz-curl-program "${pkgs.curl}/bin/curl"'
-          '';
-          preInstall = ''
-            tar -cf "$pname-$version.tar" --transform "s,^,$pname-$version/," * .[!.]*
-            src="$pname-$version.tar"
-          '';
-        }
-      );
-
 
     };
 
