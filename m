From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacs: add withPackages test for issue #388829
Date: Tue, 25 Mar 2025 01:14:19 +0000
Message-ID: <392928.patch.c9f2bd21e732@nixpkgs.nixlore.dev>
In-Reply-To: <392928@nixpkgs.nixlore.dev>
References: <392928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392928/commits/c9f2bd21e73296b9d9f768fb4a3f72d7de494b40
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/build-support/wrapper-test.nix            | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test.nix b/pkgs/applications/editors/emacs/build-support/wrapper-test.nix
index f23c8afd8856..e782bc5d50b6 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test.nix
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test.nix
@@ -10,6 +10,7 @@ runCommand "test-emacs-withPackages-wrapper"
       (emacs.pkgs.withPackages (
         epkgs: with epkgs; [
           magit
+          flx-ido
         ]
       ))
       git # needed by magit
@@ -17,5 +18,10 @@ runCommand "test-emacs-withPackages-wrapper"
   }
   ''
     emacs --batch --eval="(require 'magit)"
+
+    emacs --batch --eval="(require 'flx-ido)"
+    # transitive dependencies should be made available
+    # https://github.com/NixOS/nixpkgs/issues/388829
+    emacs --batch --eval="(require 'flx)"
     touch $out
   ''
