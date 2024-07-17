From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] emacsPackages.ligo-mode: clean
Date: Wed, 17 Jul 2024 13:06:52 +0000
Message-ID: <327909.patch.c7328d3b11b3@nixpkgs.nixlore.dev>
In-Reply-To: <327909@nixpkgs.nixlore.dev>
References: <327909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327909/commits/c7328d3b11b346a4e418cfe8c58dbd424eeca4e0
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/ligo-mode/default.nix     | 21 +++----------------
 1 file changed, 3 insertions(+), 18 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ligo-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ligo-mode/default.nix
index 23f58cf3b804..07a27a00d915 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ligo-mode/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ligo-mode/default.nix
@@ -1,36 +1,21 @@
 { lib
 , melpaBuild
 , fetchFromGitLab
-, writeText
 , unstableGitUpdater
 }:
 
-let
+melpaBuild {
   pname = "ligo-mode";
   version = "1.7.1-unstable-2024-06-28";
-  commit = "a62dff504867c4c4d9e0047114568a6e6b1eb291";
-in
-melpaBuild {
-  inherit pname version commit;
 
   src = fetchFromGitLab {
     owner = "ligolang";
     repo = "ligo";
-    rev = commit;
+    rev = "a62dff504867c4c4d9e0047114568a6e6b1eb291";
     hash = "sha256-YnI2sZCE5rStWsQYY/D+Am1rep4UdK28rlmPMmJeY50=";
   };
 
-  packageRequires = [ ];
-
-  buildInputs = [ ];
-
-  checkInputs = [ ];
-
-  recipe = writeText "recipe" ''
-    (ligo-mode :fetcher gitlab
-               :repo "ligolang/ligo"
-               :files ("tools/emacs/ligo-mode.el"))
-  '';
+  files = ''("tools/emacs/ligo-mode.el")'';
 
   passthru.updateScript = unstableGitUpdater { };
 
