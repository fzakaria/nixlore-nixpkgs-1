From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacsPackages.notdeft: implement passthru.updateScript
Date: Sun, 21 Jul 2024 22:16:15 +0000
Message-ID: <329005.patch.56fd5c06a693@nixpkgs.nixlore.dev>
In-Reply-To: <329005@nixpkgs.nixlore.dev>
References: <329005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329005/commits/56fd5c06a693bb43e86de89ba3e76963871c155f
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages/notdeft/default.nix   | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/default.nix
index 6c6bc776c122..324db6dede1f 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/default.nix
@@ -7,7 +7,9 @@
   ivy,
   pkg-config,
   tclap,
+  unstableGitUpdater,
   xapian,
+  # Configurable options
   # Include pre-configured hydras
   withHydra ? false,
   # Include Ivy integration
@@ -77,6 +79,7 @@ melpaBuild {
 
   passthru = {
     inherit notdeft-xapian;
+    updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
   };
 
   meta = {
