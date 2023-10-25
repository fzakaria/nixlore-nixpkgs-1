From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] stdenv: cross: insert no-op stages
Date: Wed, 25 Oct 2023 05:43:16 +0000
Message-ID: <263278.patch.870d96470303@nixpkgs.nixlore.dev>
In-Reply-To: <263278@nixpkgs.nixlore.dev>
References: <263278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263278/commits/870d964703035d9fe4cdd2490d70650751d4f994
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit inserts extra stages into the cross-compilation stdenv
bootstrap in order to prevent assumptions about the number of stages
from creeping back in (see previous commit).

If this commit is used without the previous commit, eval will fail
badly.  The no-op stages added by this commit serve as an example of
what wasn't possible before the PR which includes them.

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 pkgs/stdenv/cross/default.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
index dac6d1241b36..9ff2c1b683e0 100644
--- a/pkgs/stdenv/cross/default.nix
+++ b/pkgs/stdenv/cross/default.nix
@@ -33,6 +33,27 @@ in lib.init bootStages ++ [
     allowCustomOverrides = true;
   })
 
+  # Prevent (some) unwanted assumptions about the number of stages
+  # from creeping in.  Previously, nixpkgs contained code which
+  # assumed that `pkgs.stdenv.__bootPackages == pkgs.stdenv.pkgsBuildHost`.
+  #
+  # We add this no-op stage here, between pkgsBuildHost and
+  # pkgsHostHost, in order to deliberately break any code which
+  # makes that assumption -- such code will likely fail since
+  # `pkgs.stdenv.__bootPackages.hostPlatform !=
+  # pkgs.stdenv.pkgsBuildHost.hostPlatform`, and will end up trying
+  # to run `hostPlatform` binaries during the build.
+  #
+  # We previously had two additional no-op stages: one before
+  # `pkgsBuildHost`, and one after `pkgsHostHost`.  However these
+  # appeared to increase eval-time CPU usage by 1%, which was deemed
+  # undesirable.  See https://github.com/NixOS/nixpkgs/pull/251299
+  #
+  (prevStage: {
+    inherit config overlays;
+    inherit (prevStage) stdenv;
+  })
+
   # Run Packages
   (buildPackages: let
     adaptStdenv =
