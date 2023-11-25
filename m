From: "Joachim Breitner" <mail@joachim-breitner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lhs2tex: Set non-stirngly license
Date: Sat, 25 Nov 2023 16:23:22 +0000
Message-ID: <269931.patch.1ee5e8cdb523@nixpkgs.nixlore.dev>
In-Reply-To: <269931@nixpkgs.nixlore.dev>
References: <269931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269931/commits/1ee5e8cdb5233ee7bc38f38d79a56d4fa8d80d4f
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as per #269788
---
 pkgs/development/haskell-modules/configuration-common.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 7fe56b3f13d0..7e197bfb2880 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2713,4 +2713,10 @@ self: super: {
     ghc-syntax-highlighter = self.ghc-syntax-highlighter_0_0_10_0;
   });
 
+  # lhs2tex is GPL with additional permissions. We can treat it as GPL for
+  # our purposes
+  lhs2tex = super.lhs2tex.override {
+    license = lib.licenses.gpl2Plus;
+  };
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
