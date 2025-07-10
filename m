From: =?utf-8?q?Na=C3=AFm_Camille_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/87] haskellPackages.Agda: generate interface files for the primitive modules
Date: Thu, 10 Jul 2025 21:34:39 +0000
Message-ID: <424162.patch.f1a96f44914f@nixpkgs.nixlore.dev>
In-Reply-To: <424162@nixpkgs.nixlore.dev>
References: <424162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424162/commits/f1a96f44914f43f210759a5d18cb66d0d36f7f24
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-nix.nix            | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 15a076fdca78..fb88a5999acb 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1410,6 +1410,18 @@ builtins.intersectAttrs super {
     (enableCabalFlag "debug")
     # Split outputs to reduce closure size
     enableSeparateBinOutput
+    # Build the primitive library to generate its interface files.
+    # These are needed in order to use Agda in Nix builds.
+    (overrideCabal (drv: {
+      postInstall =
+        drv.postInstall or ""
+        + ''
+          agdaExe=''${bin:-$out}/bin/agda
+
+          echo "Generating Agda core library interface files..."
+          (cd "$("$agdaExe" --print-agda-data-dir)/lib/prim" && "$agdaExe" --build-library)
+        '';
+    }))
   ];
 
   # ats-format uses cli-setup in Setup.hs which is quite happy to write
