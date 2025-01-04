From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] git: remove unnecessary cmd-list.made build target
Date: Sat, 04 Jan 2025 16:02:19 +0000
Message-ID: <370888.patch.edd9d78de04a@nixpkgs.nixlore.dev>
In-Reply-To: <370888@nixpkgs.nixlore.dev>
References: <370888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370888/commits/edd9d78de04acb1efa80a542898148bef47272fd
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem to make any difference to the build results, so
specifying it explicitly is unnecessary and confusing.
---
 pkgs/applications/version-management/git/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
index edda33b5aa36..d73c21a1bf9f 100644
--- a/pkgs/applications/version-management/git/default.nix
+++ b/pkgs/applications/version-management/git/default.nix
@@ -402,7 +402,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     + lib.optionalString withManual ''
       # Install man pages
-      make "''${flagsArray[@]}" cmd-list.made install install-html \
+      make "''${flagsArray[@]}" install install-html \
         -C Documentation
     ''
 
