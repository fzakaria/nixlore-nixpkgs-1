From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gtkd: clean-up and 3.10.0 -> 3.11.0, tilix: fix build
Date: Sun, 15 Jun 2025 13:16:32 +0000
Message-ID: <415071.c2973831997@nixpkgs.nixlore.dev>
In-Reply-To: <415071@nixpkgs.nixlore.dev>
References: <415071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415071#issuecomment-2973831997
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the comments in https://aur.archlinux.org/packages/tilix could probably help:

```diff
diff --git a/pkgs/by-name/ti/tilix/package.nix b/pkgs/by-name/ti/tilix/package.nix
index 4ede51c57fcd..07b256124392 100644
--- a/pkgs/by-name/ti/tilix/package.nix
+++ b/pkgs/by-name/ti/tilix/package.nix
@@ -57,10 +57,17 @@ stdenv.mkDerivation (finalAttrs: {
     libunwind
   ];
 
-  postPatch = ''
-    chmod +x meson_post_install.py
-    patchShebangs meson_post_install.py
-  '';
+  postPatch =
+    ''
+      chmod +x meson_post_install.py
+      patchShebangs meson_post_install.py
+    ''
+    # Patch Align to GtkAlign, due to conflicting symbols
+    # https://aur.archlinux.org/cgit/aur.git/commit/PKGBUILD?h=tilix&id=220ebe293e5087d58a2fba5a34cafb4885c4ef58
+    + ''
+      substituteInPlace source/gx/tilix/{prefeditor/prefdialog.d,terminal/terminal.d} \
+        --replace-fail "(Align." "(GtkAlign."
+    '';
 
   passthru.tests.test = nixosTests.terminal-emulators.tilix;
 
```
