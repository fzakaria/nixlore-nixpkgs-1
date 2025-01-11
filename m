From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages.reflex: workaround deprecated module
Date: Sat, 11 Jan 2025 22:35:03 +0000
Message-ID: <373056.patch.f2ff77e1d677@nixpkgs.nixlore.dev>
In-Reply-To: <373056@nixpkgs.nixlore.dev>
References: <373056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373056/commits/f2ff77e1d6771e2606edee2680645ce86b5a7860
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix    | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index b34bd0659a0a..5394c2f3bde5 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1855,7 +1855,22 @@ self: super: {
   semver-range = dontCheck super.semver-range;
 
   # 2022-06-19: Disable checks because of https://github.com/reflex-frp/reflex/issues/475
-  reflex = doJailbreak (dontCheck super.reflex);
+  reflex = lib.pipe super.reflex [
+    dontCheck
+    doJailbreak
+    # Until hackage release has https://github.com/reflex-frp/reflex/pull/517
+    (overrideCabal (drv: {
+      postPatch = drv.postPatch or "" + ''
+        substituteInPlace \
+          src/Data/AppendMap.hs \
+          src/Reflex/Class.hs \
+          src/Reflex/FunctorMaybe.hs \
+          src/Reflex/Spider/Internal.hs \
+          test/DebugCycles.hs \
+          --replace-fail Data.Witherable Witherable
+      '';
+    }))
+  ];
 
   # 2024-03-02: vty <5.39 - https://github.com/reflex-frp/reflex-ghci/pull/33
   reflex-ghci = assert super.reflex-ghci.version == "0.2.0.1"; doJailbreak super.reflex-ghci;
