From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_parabolic:_2025.1.4_=E2=86=92_2025.5.4;_libnick?= =?utf-8?q?:_2025.3.3_=E2=86=92_2025.5.3?=
Date: Sun, 18 May 2025 23:23:37 +0000
Message-ID: <407480.c2889270929@nixpkgs.nixlore.dev>
In-Reply-To: <407480@nixpkgs.nixlore.dev>
References: <407480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407480#issuecomment-2889270929
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opening for review, apparently `wrapQtAppsHook` will not wrap the executable `$out/bin/org.nickvision.tubeconverter` automatically like `wrapGAppsHook` so I rearranged the wrapping code like so:

```patch
@@ -77,16 +81,28 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "UI_PLATFORM" uiPlatform)
   ];
 
+  dontWrapGApps = true;
+  dontWrapQtApps = true;
+
   preFixup =
-    lib.optionalString (uiPlatform == "gnome") "gappsWrapperArgs"
-    + lib.optionalString (uiPlatform == "qt") "qtWrapperArgs"
-    + "+=(--prefix PATH : ${
-      lib.makeBinPath [
-        aria2
-        ffmpeg
-        yt-dlp
-      ]
-    })";
+    lib.optionalString (uiPlatform == "gnome") ''
+      makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+    ''
+    + lib.optionalString (uiPlatform == "qt") ''
+      makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+    ''
+    + ''
+        makeWrapperArgs+=(--prefix PATH : ${
+          lib.makeBinPath [
+            aria2
+            ffmpeg
+            yt-dlp
+          ]
+        })
+
+      wrapProgram $out/bin/org.nickvision.tubeconverter \
+        ''${makeWrapperArgs[@]}
+    '';
 
   passthru.updateScript = nix-update-script { };
 ```

I tried refactoring with `makeWrapperArgs` but it would refuse to function properly with both gnome and qt wrappers like so

```nix
  makeWrapperArgs = [
    (lib.optionalString (uiPlatform == "gnome") "\${gappsWrapperArgs[@]}")
    (lib.optionalString (uiPlatform == "qt") "\${qtWrapperArgs[@]}")
    "--prefix PATH : ${
      lib.makeBinPath [
        aria2
        ffmpeg
        yt-dlp
      ]
    }"
  ];
```

Otherwise, two short new packages are added to accommodate this update as well as #407695 which fixes the desktop file/dbus file circumventing the wrapped executable.
