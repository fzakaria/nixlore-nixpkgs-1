From: "lnk3" <lnk3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wifiman: init at 1.2.8
Date: Sat, 16 May 2026 11:28:18 +0000
Message-ID: <371556.c4466705678@nixpkgs.nixlore.dev>
In-Reply-To: <371556@nixpkgs.nixlore.dev>
References: <371556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371556#issuecomment-4466705678
X-GitHub-Login: lnk3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/by-name/wi/wifiman/package.nix b/pkgs/by-name/wi/wifiman/package.nix
index a01f22d5203e..7888fd90232b 100644
--- a/pkgs/by-name/wi/wifiman/package.nix
+++ b/pkgs/by-name/wi/wifiman/package.nix
@@ -119,10 +119,15 @@ ENDSCRIPT
         --replace-warn "@@DAEMONPATH@@" "${daemonPath}"
       chmod +x $out/bin/wifiman-desktopd
 
-      # Wrap the desktop GUI binary. gappsWrapperArgs (from wrapGAppsHook3)
-      # contribute XDG_DATA_DIRS, GSETTINGS_SCHEMA_DIR, GI_TYPELIB_PATH, and
-      # GIO_EXTRA_MODULES so the WebKitGTK view finds gschemas/typelibs/TLS
-      # on minimal sessions that don't already populate them globally.
+
+      runHook postInstall
+    '';
+
+    # Wrap the desktop GUI binary. gappsWrapperArgs (from wrapGAppsHook3)
+    # contribute XDG_DATA_DIRS, GSETTINGS_SCHEMA_DIR, GI_TYPELIB_PATH, and
+    # GIO_EXTRA_MODULES so the WebKitGTK view finds gschemas/typelibs/TLS
+    # on minimal sessions that don't already populate them globally.
+    postFixup = ''
       wrapProgram $out/bin/wifiman-desktop \
         "''${gappsWrapperArgs[@]}" \
         --prefix PATH : ${
@@ -136,8 +141,6 @@ ENDSCRIPT
             libayatana-appindicator
           ]
         }
-
-      runHook postInstall
     '';
 
   meta = with lib; {
```
