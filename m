From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] emacs: use selinux support flag
Date: Sat, 05 Apr 2025 01:10:19 +0000
Message-ID: <396168.patch.fcd846aedabe@nixpkgs.nixlore.dev>
In-Reply-To: <396168@nixpkgs.nixlore.dev>
References: <396168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396168/commits/fcd846aedabe22ff03e1d9f9b71a802e32a15170
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs/make-emacs.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index ef8a5d923822..f0fb9a494e0c 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -9,6 +9,7 @@
 
 {
   lib,
+  config,
   stdenv,
   Xaw3d,
   acl,
@@ -85,7 +86,7 @@
   withMotif ? false,
   withNS ? stdenv.hostPlatform.isDarwin && !(variant == "macport" || noGui),
   withPgtk ? false,
-  withSelinux ? stdenv.hostPlatform.isLinux,
+  withSelinux ? config.selinuxSupport,
   withSQLite3 ? lib.versionAtLeast version "29",
   withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
   withToolkitScrollBars ? true,
