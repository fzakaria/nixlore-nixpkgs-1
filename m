From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gaphor: fix and standardize schema path
Date: Thu, 26 Jun 2025 21:28:28 +0000
Message-ID: <420165.c3010182144@nixpkgs.nixlore.dev>
In-Reply-To: <420165@nixpkgs.nixlore.dev>
References: <420165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420165#issuecomment-3010182144
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Schemas function as expected and are preserved across launches. :+1: 

[gaphor-schemas.webm](https://github.com/user-attachments/assets/2dcfca10-e49f-416a-bcc8-6e6ca130d713)


One nit: we can expose `GSCHEMA_PATH` outside of `postInstall` like so:

```diff
diff --git a/pkgs/by-name/ga/gaphor/package.nix b/pkgs/by-name/ga/gaphor/package.nix
index eb05f1001a28..8c47e5944cbf 100644
--- a/pkgs/by-name/ga/gaphor/package.nix
+++ b/pkgs/by-name/ga/gaphor/package.nix
@@ -54,6 +54,8 @@ python3Packages.buildPythonApplication rec {
     tinycss2
   ];
 
+  env.GSCHEMA_PATH = "${placeholder "out"}/share/gsettings-schemas/${pname}-${version}/glib-2.0/schemas";
+
   postInstall = ''
     install -Dm644 data/org.gaphor.Gaphor.appdata.xml -t $out/share/metainfo/
     install -Dm644 data/org.gaphor.Gaphor.desktop -t $out/share/applications/
@@ -64,7 +66,6 @@ python3Packages.buildPythonApplication rec {
     install -Dm644 data/logos/gaphor-24x24.png $out/share/icons/hicolor/24x24/apps/org.gaphor.Gaphor.png
     install -Dm644 data/logos/gaphor-48x48.png $out/share/icons/hicolor/48x48/apps/org.gaphor.Gaphor.png
 
-    GSCHEMA_PATH=$out/share/gsettings-schemas/$name/glib-2.0/schemas
     install -Dm644 gaphor/ui/installschemas/org.gaphor.Gaphor.gschema.xml -t $GSCHEMA_PATH
     glib-compile-schemas $GSCHEMA_PATH
     substituteInPlace $out/${python3Packages.python.sitePackages}/gaphor/settings.py \
```
