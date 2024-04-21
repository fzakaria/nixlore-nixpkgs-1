From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] git-annex: crypto test no longer fails on darwin
Date: Sun, 21 Apr 2024 21:52:19 +0000
Message-ID: <305846.patch.785bdac63713@nixpkgs.nixlore.dev>
In-Reply-To: <305846@nixpkgs.nixlore.dev>
References: <305846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305846/commits/785bdac637130914451e397f683ac09f5d095c71
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 660bf2d123c6..fb4afdde5bba 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -741,14 +741,6 @@ self: super: builtins.intersectAttrs super {
     executableSystemDepends = runtimeExecDeps;
     enableSharedExecutables = false;
 
-    # This is an instance of https://github.com/NixOS/nix/pull/1085
-    # Fails with:
-    #   gpg: can't connect to the agent: File name too long
-    postPatch = pkgs.lib.optionalString pkgs.stdenv.isDarwin ''
-      substituteInPlace Test.hs \
-        --replace ', testCase "crypto" test_crypto' ""
-    '' + (drv.postPatch or "");
-
     preConfigure = drv.preConfigure or "" + ''
       export HOME=$TEMPDIR
       patchShebangs .
