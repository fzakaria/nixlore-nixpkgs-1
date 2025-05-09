From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.copilot: Switch to copilot-language-server to copilot-language-server-fhs
Date: Fri, 09 May 2025 17:43:20 +0000
Message-ID: <405663.patch.06c59626fd21@nixpkgs.nixlore.dev>
In-Reply-To: <405663@nixpkgs.nixlore.dev>
References: <405663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405663/commits/06c59626fd214328d56258ffb62921c3141325d1
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because it seems like the normal package doesn't work properly
and the FHS version was introduced, see #393260 and #391748.

This also has been reported as an issue upstream:
https://github.com/copilot-emacs/copilot.el/issues/326
---
 .../emacs/elisp-packages/manual-packages/copilot/package.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/package.nix
index 4d53cecada38..dd3a6ce44680 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/package.nix
@@ -8,7 +8,7 @@
   nodejs,
   s,
   melpaBuild,
-  copilot-language-server,
+  copilot-language-server-fhs,
 }:
 melpaBuild (finalAttrs: {
   pname = "copilot";
@@ -26,7 +26,7 @@ melpaBuild (finalAttrs: {
   postPatch = ''
     substituteInPlace copilot.el \
       --replace-fail "defcustom copilot-server-executable \"copilot-language-server\"" \
-                     "defcustom copilot-server-executable \"${lib.getExe copilot-language-server}\""
+                     "defcustom copilot-server-executable \"${lib.getExe copilot-language-server-fhs}\""
   '';
 
   packageRequires = [
