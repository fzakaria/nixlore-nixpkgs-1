From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.ddterm: unbreak
Date: Wed, 22 Nov 2023 18:41:44 +0000
Message-ID: <269211.c1823291172@nixpkgs.nixlore.dev>
In-Reply-To: <269211@nixpkgs.nixlore.dev>
References: <269211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269211#issuecomment-1823291172
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The revert would look something like this:
```diff
index e195ebc9b8e3..ec7148a6763f 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverrides.nix
+++ b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
@@ -1,6 +1,7 @@
 { lib
 , ddcutil
 , easyeffects
+, fetchpatch
 , gjs
 , glib
 , gnome
@@ -49,9 +50,20 @@ super: lib.trivial.pipe super [
   (patchExtension "ddterm@amezin.github.com" (old: {
     nativeBuildInputs = [ gobject-introspection wrapGAppsHook ];
     buildInputs = [ vte ];
+    patches = [
+      (fetchpatch {
+        name = "use-same-gjs-interpreter-when-launching-script.patch";
+        url = "https://github.com/ddterm/gnome-shell-extension-ddterm/commit/0a263a15a6ac82274ebf3e4f6b98e7b226e8188a.diff";
+        hash = "sha256-pU1PbAPMRUvalLn+FxzLEW6EuJBi8hQFeV8iBymjRZc=";
+        revert = true;
+      })
+    ];
     postFixup = ''
+      # fetchpatch strips file permission changes
+      # https://github.com/NixOS/nixpkgs/issues/266556
+      wrapGApp_() { chmod +x "$1" && wrapGApp "$1"; }
       wrapGApp "$out/share/gnome-shell/extensions/ddterm@amezin.github.com/bin/com.github.amezin.ddterm"
-      wrapGApp "$out/share/gnome-shell/extensions/ddterm@amezin.github.com/ddterm/app/dependencies-notification.js"
+      wrapGApp_ "$out/share/gnome-shell/extensions/ddterm@amezin.github.com/ddterm/app/dependencies-notification.js"
     '';
   }))
```
while a store-patch is much more succinct, but does not guarantee that the `${gappsWrapperArgs[@]}` `makeWrapper` arguments take effect.
```diff
--- a/pkgs/desktops/gnome/extensions/extensionOverrides.nix
+++ b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
@@ -51,7 +51,10 @@ super: lib.trivial.pipe super [
     buildInputs = [ vte ];
     postFixup = ''
       wrapGApp "$out/share/gnome-shell/extensions/ddterm@amezin.github.com/bin/com.github.amezin.ddterm"
-      wrapGApp "$out/share/gnome-shell/extensions/ddterm@amezin.github.com/ddterm/app/dependencies-notification.js"
+      substituteInPlace "$out/share/gnome-shell/extensions/ddterm@amezin.github.com/ddterm/app/dependencies-notification.js" \
+        --replace \
+          'function get_interpreter() {' \
+          'function get_interpreter() { return "${lib.getExe gjs}";'
     '';
   }))
```
[This line change](https://github.com/ddterm/gnome-shell-extension-ddterm/commit/0a263a15a6ac82274ebf3e4f6b98e7b226e8188a#diff-22378ea9dd56013e8579f5bc48a0f599955b6d8fe4d67bed5ab6b00ae2ce7a75R122) may indicate that the wrapper is not needed?

Any preferences? I'd go for the latter option
