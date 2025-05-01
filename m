From: "rczb" <rc-zb@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerd-fonts: add with warning alias mplus for m+
Date: Thu, 01 May 2025 12:19:48 +0000
Message-ID: <403294.patch.bd5cf411ee6c@nixpkgs.nixlore.dev>
In-Reply-To: <403294@nixpkgs.nixlore.dev>
References: <403294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403294/commits/bd5cf411ee6c4898da836ee175d4c0fa508e9e7a
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/nerd-fonts/aliases.nix |  9 +++++++++
 pkgs/data/fonts/nerd-fonts/default.nix | 13 +++++++++----
 2 files changed, 18 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/data/fonts/nerd-fonts/aliases.nix

diff --git a/pkgs/data/fonts/nerd-fonts/aliases.nix b/pkgs/data/fonts/nerd-fonts/aliases.nix
new file mode 100644
index 000000000000..e29f1554f9e5
--- /dev/null
+++ b/pkgs/data/fonts/nerd-fonts/aliases.nix
@@ -0,0 +1,9 @@
+{
+  nerd-fonts,
+  lib,
+}:
+{
+  mplus =
+    lib.warnOnInstantiate "nerd-fonts.mplus has been renamed to nerd-fonts.\"m+\""
+      nerd-fonts."m+";
+}
diff --git a/pkgs/data/fonts/nerd-fonts/default.nix b/pkgs/data/fonts/nerd-fonts/default.nix
index b1620a44c173..b96e9540db3e 100644
--- a/pkgs/data/fonts/nerd-fonts/default.nix
+++ b/pkgs/data/fonts/nerd-fonts/default.nix
@@ -94,10 +94,15 @@ let
       };
     };
 
-  nerdFonts = lib.trivial.pipe fontsInfo [
-    (map (font: lib.nameValuePair (convertAttrName font.caskName) (makeNerdFont font)))
-    builtins.listToAttrs
-  ];
+  nerdFonts =
+    lib.trivial.pipe fontsInfo [
+      (map (font: lib.nameValuePair (convertAttrName font.caskName) (makeNerdFont font)))
+      builtins.listToAttrs
+    ]
+    // import ./aliases.nix {
+      inherit lib;
+      nerd-fonts = nerdFonts;
+    };
 in
 
 nerdFonts
