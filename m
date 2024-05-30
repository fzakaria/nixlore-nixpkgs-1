From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs.pkgs.consult-gh: convert to a new rec-less format
Date: Thu, 30 May 2024 15:55:17 +0000
Message-ID: <315934.patch.5f0330e33b5a@nixpkgs.nixlore.dev>
In-Reply-To: <315934@nixpkgs.nixlore.dev>
References: <315934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315934/commits/5f0330e33b5a4195bd9b220fd0242fd5255ec3e9
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/consult-gh/default.nix    | 65 +++++++++----------
 1 file changed, 30 insertions(+), 35 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/default.nix
index 64addcf38893..91fddc9a4237 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/default.nix
@@ -4,49 +4,44 @@
 , consult
 , embark
 , forge
-, gh
 , markdown-mode
 , writeText
-, unstableGitUpdater
 }:
 
 let
-  commit = "1fe876d9552b6ec6af257a4299a34eca99b40539";
-in
-melpaBuild {
-  pname = "consult-gh";
-  version = "20230706.438";
-
-  inherit commit;
+  argset = {
+    pname = "consult-gh";
+    ename = "consult-gh";
+    version = "20231206.1823";
 
-  src = fetchFromGitHub {
-    owner = "armindarvish";
-    repo = "consult-gh";
-    rev = commit;
-    hash = "sha256-bi+qlNvNMXbS4cXbXt01txwD2NAyAqJGNKeOtdtj7tg=";
-  };
+    src = fetchFromGitHub {
+      owner = "armindarvish";
+      repo = "consult-gh";
+      rev = "a035eac54a3be270168e86f32075e5f6f426c103";
+      hash = "sha256-qZ7ra8Q8kcBDfR832rquKn8fy0UrNhonHZcX1oCz3dI=";
+    };
 
-  packageRequires = [
-    consult
-    embark
-    forge
-    gh
-    markdown-mode
-  ];
+    commit = argset.src.rev;
 
-  recipe = writeText "recipe" ''
-    (consult-gh
-      :repo "armindarvish/consult-gh"
-      :fetcher github
-      :files ("consult-gh-embark.el" "consult-gh-forge.el" "consult-gh.el"))
-  '';
+    packageRequires = [
+      consult
+      embark
+      forge
+      markdown-mode
+    ];
 
-  passthru.updateScript = unstableGitUpdater { };
+    recipe = writeText "recipe" ''
+      (consult-gh
+       :repo "armindarvish/consult-gh"
+       :fetcher github)
+    '';
 
-  meta = {
-    homepage = "https://github.com/armindarvish/consult-gh";
-    description = "A GitHub CLI client inside GNU Emacs using Consult";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
+    meta = {
+      homepage = "https://github.com/armindarvish/consult-gh";
+      description = "A GitHub CLI client inside GNU Emacs using Consult";
+      license = lib.licenses.gpl3Only;
+      maintainers = with lib.maintainers; [ AndersonTorres ];
+    };
   };
-}
+in
+melpaBuild argset
