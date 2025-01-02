From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] emacsPackages.copilot: Make the package use a compatible version of the server
Date: Thu, 02 Jan 2025 13:32:57 +0000
Message-ID: <370235.patch.9dd2f25c2b1e@nixpkgs.nixlore.dev>
In-Reply-To: <370235@nixpkgs.nixlore.dev>
References: <370235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370235/commits/9dd2f25c2b1ef93daec35953d962f00a840a0a93
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/copilot/package.nix          | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/package.nix
index 2c6bbd7fb465..86109b57a2ac 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/package.nix
@@ -10,6 +10,20 @@
   melpaBuild,
   copilot-node-server,
 }:
+let
+  # The Emacs package isn't compatible with the latest
+  # copilot-node-server so we have to set a specific revision
+  # https://github.com/copilot-emacs/copilot.el/issues/344
+  pinned-copilot-node-server = copilot-node-server.overrideAttrs (old: rec {
+    version = "1.27.0";
+    src = fetchFromGitHub {
+      owner = "jfcherng";
+      repo = "copilot-node-server";
+      rev = version;
+      hash = "sha256-Ds2agoO7LBXI2M1dwvifQyYJ3F9fm9eV2Kmm7WITgyo=";
+    };
+  });
+in
 melpaBuild {
   pname = "copilot";
   version = "0-unstable-2024-12-28";
@@ -25,7 +39,7 @@ melpaBuild {
 
   patches = [
     (replaceVars ./specify-copilot-install-dir.patch {
-      copilot-node-server = copilot-node-server;
+      copilot-node-server = pinned-copilot-node-server;
     })
   ];
   packageRequires = [
