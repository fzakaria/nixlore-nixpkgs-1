From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] emacsPackages.voicemacs: use melpaBuild
Date: Sun, 07 Jul 2024 04:03:14 +0000
Message-ID: <325168.patch.ebf9b608d728@nixpkgs.nixlore.dev>
In-Reply-To: <325168@nixpkgs.nixlore.dev>
References: <325168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325168/commits/ebf9b608d72883295b0c259b42a2b3d0c2a4d238
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../voicemacs/0000-add-missing-require.patch  | 38 +++++++++++++
 .../voicemacs/add-missing-require.patch       | 38 -------------
 .../manual-packages/voicemacs/default.nix     | 54 ++++++++++---------
 3 files changed, 66 insertions(+), 64 deletions(-)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/voicemacs/0000-add-missing-require.patch
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/voicemacs/add-missing-require.patch

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/voicemacs/0000-add-missing-require.patch b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/voicemacs/0000-add-missing-require.patch
new file mode 100644
index 000000000000..58c043bf78ed
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/voicemacs/0000-add-missing-require.patch
@@ -0,0 +1,38 @@
+From eb9fefe7eddee0b22c7c1104eb9133ed595c55f9 Mon Sep 17 00:00:00 2001
+From: adisbladis <adisbladis@gmail.com>
+Date: Fri, 23 Sep 2022 14:52:34 +1200
+Subject: [PATCH] Add missing (require)'s
+
+---
+ voicemacs-server.el | 2 ++
+ voicemacs.el        | 2 ++
+ 2 files changed, 4 insertions(+)
+
+diff --git a/voicemacs-server.el b/voicemacs-server.el
+index edfe74c..04ffdf2 100644
+--- a/voicemacs-server.el
++++ b/voicemacs-server.el
+@@ -1,5 +1,7 @@
+ (require 'cl-lib)
+ (require 'json-rpc-server)
++(require 'f)
++(require 'porthole)
+ 
+ 
+ (defvar voicemacs--update-response-timeout 3
+diff --git a/voicemacs.el b/voicemacs.el
+index b93e80b..d790636 100644
+--- a/voicemacs.el
++++ b/voicemacs.el
+@@ -18,6 +18,8 @@
+   (require 'voicemacs-extend-company))
+ 
+ 
++(require 'yasnippet)
++
+ (voicemacs-define-sync voicemacs
+   :update t
+   :enable nil
+-- 
+2.37.2
+
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/voicemacs/add-missing-require.patch b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/voicemacs/add-missing-require.patch
deleted file mode 100644
index 58c043bf78ed..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/voicemacs/add-missing-require.patch
+++ /dev/null
@@ -1,38 +0,0 @@
-From eb9fefe7eddee0b22c7c1104eb9133ed595c55f9 Mon Sep 17 00:00:00 2001
-From: adisbladis <adisbladis@gmail.com>
-Date: Fri, 23 Sep 2022 14:52:34 +1200
-Subject: [PATCH] Add missing (require)'s
-
----
- voicemacs-server.el | 2 ++
- voicemacs.el        | 2 ++
- 2 files changed, 4 insertions(+)
-
-diff --git a/voicemacs-server.el b/voicemacs-server.el
-index edfe74c..04ffdf2 100644
---- a/voicemacs-server.el
-+++ b/voicemacs-server.el
-@@ -1,5 +1,7 @@
- (require 'cl-lib)
- (require 'json-rpc-server)
-+(require 'f)
-+(require 'porthole)
- 
- 
- (defvar voicemacs--update-response-timeout 3
-diff --git a/voicemacs.el b/voicemacs.el
-index b93e80b..d790636 100644
---- a/voicemacs.el
-+++ b/voicemacs.el
-@@ -18,6 +18,8 @@
-   (require 'voicemacs-extend-company))
- 
- 
-+(require 'yasnippet)
-+
- (voicemacs-define-sync voicemacs
-   :update t
-   :enable nil
--- 
-2.37.2
-
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/voicemacs/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/voicemacs/default.nix
index 60f3e3a75e05..4dc7b493cb91 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/voicemacs/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/voicemacs/default.nix
@@ -1,21 +1,22 @@
-{ trivialBuild
-, lib
-, fetchFromGitHub
-, avy
-, json-rpc-server
-, f
-, nav-flash
-, helm
-, cl-lib
-, porthole
-, default-text-scale
-, bind-key
-, yasnippet
-, company
-, company-quickhelp
+{
+  lib,
+  avy,
+  bind-key,
+  cl-lib,
+  company,
+  company-quickhelp,
+  default-text-scale,
+  f,
+  fetchFromGitHub,
+  helm,
+  json-rpc-server,
+  melpaBuild,
+  nav-flash,
+  porthole,
+  yasnippet,
 }:
 
-trivialBuild {
+melpaBuild {
   pname = "voicemacs";
   version = "0-unstable-2022-02-16";
 
@@ -23,28 +24,29 @@ trivialBuild {
     owner = "jcaw";
     repo = "voicemacs";
     rev = "d91de2a31c68ab083172ade2451419d6bd7bb389";
-    sha256 = "sha256-/MBB2R9/V0aYZp15e0vx+67ijCPp2iPlgxe262ldmtc=";
+    hash = "sha256-/MBB2R9/V0aYZp15e0vx+67ijCPp2iPlgxe262ldmtc=";
   };
 
-  patches = [ ./add-missing-require.patch ];
+  patches = [ ./0000-add-missing-require.patch ];
 
   packageRequires = [
     avy
-    json-rpc-server
+    bind-key
+    cl-lib
+    company
+    company-quickhelp
+    default-text-scale
     f
-    nav-flash
     helm
-    cl-lib
+    json-rpc-server
+    nav-flash
     porthole
-    default-text-scale
-    bind-key
     yasnippet
-    company-quickhelp
   ];
 
   meta = {
-    description = "Voicemacs is a set of utilities for controlling Emacs by voice";
+    homepage = "https://github.com/jcaw/voicemacs/";
+    description = "Set of utilities for controlling Emacs by voice";
     license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.all;
   };
 }
