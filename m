From: "Brian Leung" <leungbk@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] melpa: Account for recent breaking change in Emacs 30
Date: Sun, 24 Dec 2023 00:20:32 +0000
Message-ID: <276401.patch.8178cdfd4d00@nixpkgs.nixlore.dev>
In-Reply-To: <276401@nixpkgs.nixlore.dev>
References: <276401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276401/commits/8178cdfd4d006ec24b9670325607f1e320eed248
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

package--prepare-dependencies has been renamed in a recent revision of
Emacs 30.
---
 pkgs/build-support/emacs/melpa.nix            |  2 +-
 .../package-build-lm-package-requires.patch   | 22 +++++++++++++++++++
 2 files changed, 23 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/build-support/emacs/package-build-lm-package-requires.patch

diff --git a/pkgs/build-support/emacs/melpa.nix b/pkgs/build-support/emacs/melpa.nix
index 85bc8aa37b3a..2fb22aee911e 100644
--- a/pkgs/build-support/emacs/melpa.nix
+++ b/pkgs/build-support/emacs/melpa.nix
@@ -44,7 +44,7 @@ import ./generic.nix { inherit lib stdenv emacs texinfo writeText gcc; } ({
       sha256 = "17z0wbqdd6fspbj43yq8biff6wfggk74xgnaf1xx6ynsp1i74is5";
     };
 
-    patches = [ ./package-build-dont-use-mtime.patch ];
+    patches = [ ./package-build-dont-use-mtime.patch ./package-build-lm-package-requires.patch ];
 
     dontConfigure = true;
     dontBuild = true;
diff --git a/pkgs/build-support/emacs/package-build-lm-package-requires.patch b/pkgs/build-support/emacs/package-build-lm-package-requires.patch
new file mode 100644
index 000000000000..8b9127bb8328
--- /dev/null
+++ b/pkgs/build-support/emacs/package-build-lm-package-requires.patch
@@ -0,0 +1,22 @@
+diff --git a/package-build.el b/package-build.el
+index e572045..32affb2 100644
+--- a/package-build.el
++++ b/package-build.el
+@@ -553,9 +553,11 @@ still be renamed."
+                         nil t)
+                        (match-string-no-properties 1)))
+                 "No description available.")
+-            (when-let ((require-lines (lm-header-multiline "package-requires")))
+-              (package--prepare-dependencies
+-               (package-read-from-string (mapconcat #'identity require-lines " "))))
++            (if (fboundp 'lm-package-requires)
++                (lm-package-requires)
++              (when-let ((require-lines (lm-header-multiline "package-requires")))
++                (package--prepare-dependencies
++                 (package-read-from-string (mapconcat #'identity require-lines " ")))))
+             :kind       (or type 'single)
+             :url        (lm-homepage)
+             :keywords   (lm-keywords-list)
+-- 
+2.42.0
+
