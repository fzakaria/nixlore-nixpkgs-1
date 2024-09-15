From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: factor out elisp package override helpers
Date: Sun, 15 Sep 2024 03:15:53 +0000
Message-ID: <341964.patch.980f840859cf@nixpkgs.nixlore.dev>
In-Reply-To: <341964@nixpkgs.nixlore.dev>
References: <341964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341964/commits/980f840859cfe91b6702440d36c40d7a83a46c0f
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/elpa-devel-packages.nix    |  8 ++---
 .../emacs/elisp-packages/elpa-packages.nix    |  8 ++---
 .../elisp-packages/lib-override-helper.nix    | 28 +++++++++++++++
 .../emacs/elisp-packages/melpa-packages.nix   | 36 ++++---------------
 4 files changed, 41 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/lib-override-helper.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-devel-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-devel-packages.nix
index 5f9a2196f9c3..5744eaa4e5a1 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/elpa-devel-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/elpa-devel-packages.nix
@@ -26,11 +26,9 @@ formats commits for you.
 
 self: let
 
-  markBroken = pkg: pkg.override {
-    elpaBuild = args: self.elpaBuild (args // {
-      meta = (args.meta or {}) // { broken = true; };
-    });
-  };
+  inherit (import ./lib-override-helper.nix pkgs)
+    markBroken
+    ;
 
   # Use custom elpa url fetcher with fallback/uncompress
   fetchurl = buildPackages.callPackage ./fetchelpa.nix { };
diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix
index 283c762bd2ae..d20a2249703b 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix
@@ -26,11 +26,9 @@ formats commits for you.
 
 self: let
 
-  markBroken = pkg: pkg.override {
-    elpaBuild = args: self.elpaBuild (args // {
-      meta = (args.meta or {}) // { broken = true; };
-    });
-  };
+  inherit (import ./lib-override-helper.nix pkgs)
+    markBroken
+    ;
 
   # Use custom elpa url fetcher with fallback/uncompress
   fetchurl = buildPackages.callPackage ./fetchelpa.nix { };
diff --git a/pkgs/applications/editors/emacs/elisp-packages/lib-override-helper.nix b/pkgs/applications/editors/emacs/elisp-packages/lib-override-helper.nix
new file mode 100644
index 000000000000..74d185641e3d
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/lib-override-helper.nix
@@ -0,0 +1,28 @@
+pkgs:
+
+rec {
+  buildWithGit =
+    pkg:
+    pkg.overrideAttrs (previousAttrs: {
+      nativeBuildInputs = previousAttrs.nativeBuildInputs or [ ] ++ [ pkgs.git ];
+    });
+
+  dontConfigure = pkg: pkg.overrideAttrs { dontConfigure = true; };
+
+  externalSrc =
+    pkg: epkg:
+    pkg.overrideAttrs (previousAttrs: {
+      inherit (epkg) src version;
+      propagatedUserEnvPkgs = previousAttrs.propagatedUserEnvPkgs or [ ] ++ [ epkg ];
+    });
+
+  fix-rtags = pkg: dontConfigure (externalSrc pkg pkgs.rtags);
+
+  markBroken =
+    pkg:
+    pkg.overrideAttrs (previousAttrs: {
+      meta = previousAttrs.meta or { } // {
+        broken = true;
+      };
+    });
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 2a31b8d97cc8..a8285a4d790c 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -30,35 +30,13 @@ in
 
 { lib, pkgs }: variant: self:
 let
-  dontConfigure = pkg:
-    pkg.override (args: {
-      melpaBuild = drv: args.melpaBuild (drv // {
-        dontConfigure = true;
-      });
-    });
-
-  markBroken = pkg:
-    pkg.override (args: {
-      melpaBuild = drv: args.melpaBuild (drv // {
-        meta = (drv.meta or { }) // { broken = true; };
-      });
-    });
-
-  externalSrc = pkg: epkg:
-    pkg.override (args: {
-      melpaBuild = drv: args.melpaBuild (drv // {
-        inherit (epkg) src version;
-
-        propagatedUserEnvPkgs = [ epkg ];
-      });
-    });
-
-  buildWithGit = pkg: pkg.overrideAttrs (attrs: {
-    nativeBuildInputs =
-      (attrs.nativeBuildInputs or [ ]) ++ [ pkgs.git ];
-  });
-
-  fix-rtags = pkg: dontConfigure (externalSrc pkg pkgs.rtags);
+  inherit (import ./lib-override-helper.nix pkgs)
+    buildWithGit
+    dontConfigure
+    externalSrc
+    fix-rtags
+    markBroken
+    ;
 
   generateMelpa = lib.makeOverridable ({ archiveJson ? defaultArchive
                                        }:
