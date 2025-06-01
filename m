From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] haskellPackages.gi-vte: drop patch
Date: Sun, 01 Jun 2025 21:38:16 +0000
Message-ID: <413046.patch.b79d0b5f455e@nixpkgs.nixlore.dev>
In-Reply-To: <413046@nixpkgs.nixlore.dev>
References: <413046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413046/commits/b79d0b5f455e040a84bfd16f3635276d976d9268
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have 2.91.35+ now, so the patch is included.
---
 .../haskell-modules/configuration-common.nix  | 20 -------------------
 1 file changed, 20 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index b62122a4c420..bba8ba028e96 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2135,26 +2135,6 @@ self: super:
   gi-gtk_4 = self.gi-gtk_4_0_12;
   gi-gdk_4 = self.gi-gdk_4_0_10;
 
-  # Missing dependency on gi-gdkpixbuf
-  # https://github.com/haskell-gi/haskell-gi/commit/889f478456b38425eca7df42b01f85fae626f113
-  # Fixed in 2.91.35
-  gi-vte = overrideCabal (
-    oldAttrs:
-    assert lib.versionOlder oldAttrs.version "2.91.35";
-    {
-      # This is implemented as a sed expression instead of pulling a patch
-      # from upstream because the gi-vte repo doesn't actually contain a
-      # gi-vte.cabal file. The gi-vte.cabal file is generated from metadata in
-      # the repo.
-      postPatch =
-        (oldAttrs.postPatch or "")
-        + ''
-          sed -i 's/\(gi-gtk == .*\),/\1, gi-gdkpixbuf == 2.0.*,/' ./gi-vte.cabal
-        '';
-      buildDepends = (oldAttrs.buildDepends or [ ]) ++ [ self.gi-gdkpixbuf ];
-    }
-  ) super.gi-vte;
-
   # 2023-04-09: haskell-ci needs Cabal-syntax 3.10
   # 2024-03-21: pins specific version of ShellCheck
   # 2025-03-10: jailbreak, https://github.com/haskell-CI/haskell-ci/issues/771
