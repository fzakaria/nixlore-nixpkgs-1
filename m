From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] updater-emacs: use nixpkgs packages instead of pinned ones
Date: Wed, 10 Jan 2024 15:40:29 +0000
Message-ID: <280059.patch.662bf47ef25b@nixpkgs.nixlore.dev>
In-Reply-To: <280059@nixpkgs.nixlore.dev>
References: <280059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280059/commits/662bf47ef25b55141003015efbd19444776d605c
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those packages are years old and very stable; no need to pin them.
---
 .../emacs/elisp-packages/updater-emacs.nix    | 29 ++-----------------
 1 file changed, 2 insertions(+), 27 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/updater-emacs.nix b/pkgs/applications/editors/emacs/elisp-packages/updater-emacs.nix
index 0f69da2384d5..5b6d65a2d887 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/updater-emacs.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/updater-emacs.nix
@@ -1,33 +1,8 @@
 let
   pkgs = import ../../../../.. {};
 
-  emacsEnv = pkgs.emacs.pkgs.withPackages (epkgs: let
-
-    promise = epkgs.trivialBuild {
-      pname = "promise";
-      version = "1";
-      src = pkgs.fetchFromGitHub {
-        owner = "bendlas";
-        repo = "emacs-promise";
-        rev = "4da97087c5babbd8429b5ce62a8323b9b03c6022";
-        sha256 = "0yin7kj69g4zxs30pvk47cnfygxlaw7jc7chr3b36lz51yqczjsy";
-      };
-    };
-
-    semaphore = epkgs.trivialBuild {
-      pname = "semaphore";
-      version = "1";
-      packageRequires = [ promise ];
-      src = pkgs.fetchFromGitHub {
-        owner = "webnf";
-        repo = "semaphore.el";
-        rev = "93802cb093073bc6a6ccd797328dafffcef248e0";
-        sha256 = "09pfyp27m35sv340xarhld7xx2vv5fs5xj4418709iw6l6hpk853";
-      };
-    };
-
-  in [ promise semaphore ]);
-
+  emacsEnv = pkgs.emacs.pkgs.withPackages(epkgs: with epkgs; [
+    promise semaphore ]);
 in pkgs.mkShell {
   packages = [
     pkgs.git
