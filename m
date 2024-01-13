From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.pandoc-cli: install man pages
Date: Sat, 13 Jan 2024 21:13:53 +0000
Message-ID: <280814.patch.89abea542fed@nixpkgs.nixlore.dev>
In-Reply-To: <280814@nixpkgs.nixlore.dev>
References: <280814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280814/commits/89abea542feda424271d14ee1ef3bfd70ace8571
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the pandoc package was split both upstream and Nixpkgs forgot to
move the man page from `pandoc` to the new `pandoc-cli`.
This has been fixed in pandoc-cli 3.1.10, but Nixpkgs is still stuck at
0.1.1.1. For the time being we can copy the man page from the `pandoc`
package.
---
 pkgs/development/haskell-modules/configuration-common.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 482abb918e02..cfa0b44e475d 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2008,7 +2008,13 @@ self: super: {
       texmath = self.texmath_0_12_8_6;
     };
   in {
-    pandoc-cli = super.pandoc-cli.overrideScope pandoc-cli-overlay;
+    pandoc-cli = overrideCabal (old: {
+      buildTools = (old.buildTools or []) ++ [ pkgs.buildPackages.installShellFiles ];
+      postInstall = ''
+        # replace with `installManPage man/*` once pandoc ≥ 3.1.10
+        install -Dm 555 '${self.pandoc}'/share/man/man1/* -t "$out"/share/man/man1/
+      '' + (old.postInstall or "");
+    }) (super.pandoc-cli.overrideScope pandoc-cli-overlay);
     pandoc_3_1_11 = doDistribute (super.pandoc_3_1_11.overrideScope pandoc-cli-overlay);
     pandoc-lua-engine = super.pandoc-lua-engine.overrideScope pandoc-cli-overlay;
   })
